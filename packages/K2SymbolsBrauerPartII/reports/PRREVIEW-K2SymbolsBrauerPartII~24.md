# Review of K2SymbolsBrauerPartII (pull request #7211 at 77ffc65)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 119 lines changed since `9b45194`, which name the Tau Ceti declarations realising §§3.1–3.4, take the conic definition and its two theorems out of `Suggested.lean` (it now declares nothing) and correct the module docstring. Every named declaration exists at the pin with the README's hypotheses and conventions, the three small corrections of the previous review are repaired, and the fingerprint record now classifies every unit of this roadmap. No finding, no small correction and no format note; the mutual supply with SeveriBrauerVarietiesAndMerkurjevSuslin is the deferred finding D01, which stands. Nothing is left for a human to decide.

## Deferred findings

- D01 — stands
- D02 — resolved: the record's entry was redone; the check reads all 33 units of this roadmap as editorial, with no unit unclassified.

## Previous findings

The previous report had no finding (R); its three small corrections are accounted for here.

- C01 — repaired: §§3.3–3.4 carry `*In Tau Ceti:*` lines for the conic sign and the conic/Hilbert equality; `Suggested.lean` declares nothing, and its docstring and "How to read the build" say the pin proves them.
- C02 — repaired: §§3.1–3.2 name `TauCeti.SymbolGroup.normResidueHom`, its symbol formula, exponent change, surjectivity and full-root section; the docstring lists only the invariant comparison as missing, with Matsumoto's identification.
- C03 — repaired: deferred as D02, now resolved; the description's sentence that the record classifies every changed section holds at this head.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.3 line: `TauCeti.conicSymbol` and its real criterion | (0,0), (1,−1), (−1,−1) over ℝ; (r,1−r) at r=0, 1 | (0,0): no point, −1, r≤0∧s≤0 true; (1,−1): point (1,0), +1, r≤0 false; (−1,−1): −1; r=0: 0+1·1=1, +1; r=1: 1+0=1, +1 | pin's definition and theorems are the README's; pin allows any commutative ring, wider | none |
| §3.3 line: `conicSymbol_rat_mul_ne_mul` | (3,−1), (7,−1), (21,−1) over ℚ | 3x²=1+y²: 3-adic valuation odd against even for a sum of two squares, −1; same at 7; 21 at 3: −1; product (−1)(−1)=1≠−1 | holds | none |
| §3.4 line: `TauCeti.conicSymbol_eq_hilbertSymbol` | (−1,−1) over ℝ; (1,t) over 𝔽₂(t) | ℝ: conic −1, −1=x²+y² unsolvable, Hilbert −1; 𝔽₂(t): conic +1 by (1,0), t=(x−y)² unsolvable, −1, so `2≠0` is needed and the pin has it | holds with the README's hypotheses | none |
| §3.1 line: `normResidueHom`, `normResidueHom_symbol`, Artin-first | n=1; n=2 on ℚ₂; w=6, m=3 | n=1: μ₁ trivial, value 1; ℚ₂: {−1,−1}↦(−1,−1)₂=−1; power map ζ↦ζ^(6/3)=ζ², as §3.1 says, not ζ⁴; pin: second argument supplies the root, first enters `artinMap` | same map and convention on the symbol group | none |
| §3.2 line: `exists_normResidueHom_comp_eq_id` | ℚ₂, w=2 | pin: degree `Nat.card (torsion Kˣ)`, section η↦{η,x} with (η,x)=η; ℚ₂: x=−1, −1↦{−1,−1}, value −1 | the full-root section of §3.2 | none |
| Docstring: nothing statable and unproved; invariant comparison and Matsumoto missing | search of the pin | no injectivity of `toAlgebraicK2`; `normResidueHom` occurs in two local modules only, no invariant formula, no all-place map | docstring true at the pin | none |
| Fingerprint record: §§3.1–3.4 editorial | merge base against head | statements, hypotheses and Checks identical; added record lines; `conicSymbol` names now carry the `TauCeti` namespace | editorial right; check reads all 33 units | none |

The rows for the untouched statements stand as in the previous review, of `9b45194`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 | KTheoryFiniteLocalFields §§3.1–3.2 | yes | yes | full norm-residue map and coordinate formula; Needs line unchanged |
| §3.1 | K2SymbolsBrauer §§5.1–5.2, 7.1–7.3 | yes | yes | symbol presentation and Milnor-to-classical comparison; unchanged |
| §3.1 | ClassicalArithmeticCompletion §§1.14, 1.25 | yes | yes | degree-n norm-residue symbol, bimultiplicativity and Steinberg relation; unchanged |
| §3.2 | KTheoryFiniteLocalFields §3.3 | yes | yes | surjectivity and the norm-residue kernel; unchanged |
| §3.2 | K2SymbolsBrauer §§7.1–7.3 | yes | yes | unchanged |
| §3.4 | QuadraticFormInvariants §§6C, 6E | yes | yes | Hilbert symbol and Hasse invariants; unchanged |
| §3.4 | K2SymbolsBrauer §12.5 and §§5.1–5.2 | yes | yes | real sign symbol; uniqueness; unchanged |

- Library declarations opened at the pin (Tau Ceti `9843f4f`, moved from `f98bd9c` by the merge of main): all 53 names on the README's `*In Tau Ceti:*` lines exist; the 16 new ones read in `NumberTheory/HilbertSymbol/Conic.lean` and `NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.lean`, with `normResidueSymbol` in `NormResidueSymbol/Basic.lean`.
- Source locators checked, where the sample falls in the changed sections: Weibel III.6.2.1 (weibel line 13376, p.232), 6.2.2 (line 13394, p.233), 6.2.3 (line 13406, p.233), 6.2.5 (line 13450, p.234), as §§3.1–3.4 cite them. The diff changes no locator.
- The pull request's text: the paragraph on this roadmap and the paragraph on the record agree with this head (eight Lean declarations removed, the file declaring nothing, the record lines of §§1.4, 2.1–2.3 and 3.1–3.4, the docstring's Matsumoto sentence).
- Merge base against head: no layer or item removed or retitled; one heading added (the supplier contract From SeveriBrauerVarietiesAndMerkurjevSuslin).
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 0e80dd520642`. Outside the pull request's own folders and its record file nothing changes.
- Elaboration: `lake env lean` on `Suggested.lean` prints nothing; the file has no declaration, so there is no signature to compare and no one-tactic probe to run.
- Overlaps: one other open pull request changes this roadmap and merges cleanly with this head; none drops an id cited here.
- Filed text: none found.

Overlap check: read KTheoryFiniteLocalFields, K2SymbolsBrauer, ArithmeticKTheory (main and this head) and SeveriBrauerVarietiesAndMerkurjevSuslin (this pull request). Shared, as in the previous review: the degree-two norm-residue map, owner KTheoryFiniteLocalFields §3.0a; its bijectivity, owner SeveriBrauerVarietiesAndMerkurjevSuslin §3.2; the local norm-residue map on K₂, owner KTheoryFiniteLocalFields §§3.1–3.3, transported here in §§3.1–3.2.

Source independence: changed passages only: 8 changed passages (four record lines, three sentences with renamed declarations, the docstring) compared with 1 source, weibel III.6.2.1–6.2.5, none shared; largest share weibel, 21 of 57 source mentions, as in the previous review; contents not compared (no layer added, removed or reordered).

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
