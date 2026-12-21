# Review of EllipticKTheory (pull request #7211 at ef89d56)
**Verdict:** accepted

**Summary.** An incremental re-review of 1 changed line since `1580e81`: the folder's only change is the line `core = true` in `metadata.toml`, which is the line `main` already has, and the README and `Suggested.lean` are unchanged. Because the suppliers this roadmap cites changed in the same pull request, I resolved its citations of KTheoryFiniteLocalFields §§3.0a–3.0b, NormResidueIsomorphism §§7.3–7.4 and SchemeKTheoryOperations §6.9 again at this head; each still states what is used. No finding: accepted, with one small correction (the three supplier gaps inherited from main) and one format note on untouched text, neither blocking. Nothing is left for a human to decide.

## C01 — The three supplier gaps inherited from main remain

`gap:field-motivic-comparisons` (MotivesAndAlgebraicCycles §§4.4, 4.7–4.8), `gap:motivic-k-comparisons` (SchemeKTheoryOperations §§4.5, 6.9) and `gap:general-scheme-adams-pullback` (SchemeKTheoryOperations §6.8) still stand in §§5.7 and 5.9 (lines 1266, 1275, 1335), the Layer 5 Dependencies (line 1433), the ownership bullet (line 2473) and the "What SchemeKTheoryOperations must provide" paragraphs. A reader of those lines is pointed to supplier sections that do not yet state what is used. The pull request introduces none of them, so this does not block. The repair, when the roadmap is next revised, is to state each requirement in its supplier as a new section at the end of the layer whose subject it is (or here, if it is special to this roadmap), and cite that section.

## N01 — Untouched text: five names in code font in the KTheoryFiniteLocalFields contract and in §5.6 are declared nowhere

`blochGabberKato`, `motivicCycles`, `motivicToK`, `geisserLevine_motivicConcentration` and `geisserLevine_fieldComparison` (Exact supplier contracts and §5.6) occur in neither the README nor the `Suggested.lean` of KTheoryFiniteLocalFields, at this head or on main, so a reader who searches for them finds nothing. Cite the sections by number, or write the names in prose.

## Previous findings

- The previous report (at `1580e81`) had no finding (no R item).
- C01 (inherited supplier gaps) — not repaired: untouched text, lines 1266, 1275, 1335, 1433, 2473; written again as C01, not blocking.
- N01 (five undeclared names in code font) — not repaired: untouched text; written again as N01.

## Verified sound

**What changed.** `TauCetiRoadmap/EllipticKTheory/metadata.toml` gains `core = true`. The file on `main` reads `topic = "math.KT"`, `core = true`, so the head now equals `main` there and the pull request's change to the folder against `main` is the README alone (21 lines, as in the previous review). The key is right for the subject (algebraic K-theory of elliptic curves and curves over finite fields: algebra and number theory). The diff adds no section, target or source.

**Supplier citations re-resolved (the suppliers' text changed since `1580e81`; this roadmap's citing sections did not)**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§5.7, 5.9, Layer 5 Dependencies | KTheoryFiniteLocalFields §§3.0a and 3.0b | yes, at head (headings at README lines 488 and 527) | yes: §3.0a tower and cycle class map; §3.0b `ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i`, iso for p ≤ i, injective at p = i+1, smooth X, every field, m invertible | the changes to §3.0a since `1580e81` add the homotopy-invariance proof and Gersten wording; nothing used here is removed |
| Scope bullet; KTheoryFiniteLocalFields contract | NormResidueIsomorphism §§7.3–7.4 | yes, at head | yes: §7.3 Galois symbol bijective for every field, m invertible, n ≥ 0; §7.4 Beilinson–Lichtenbaum, "The complexes here are those of MotivesAndAlgebraicCycles §4.4" | statements of §§7.3–7.4 unchanged; only the proof reference of §7.2 and the consumer list moved |
| §§5.7, 5.9; SchemeKTheoryOperations contract | SchemeKTheoryOperations §§2.7, 4.5, 6.8, 6.9 | yes, at head | §2.7 yes; §§4.5, 6.8, 6.9 through the inherited gaps | §6.9 at this head constructs `H•(S)` itself; C01 |
| §§5.7, 5.9 | MotivesAndAlgebraicCycles §§4.4, 4.7–4.8 | yes, main | through the inherited gap | C01 |

**Adversarial table**

| Statement | Instance | Values computed | Result | Change |
|---|---|---|---|---|
| §5.7 geometric K-groups, étale step through KTheoryFiniteLocalFields §3.0b (the statement the unchanged citing lines rest on) | Ē elliptic over F̄_q, m = ℓ^ν, ℓ ≠ p, weight 1 | p = 1: motivic `H^{1,1}` = extension of `Pic[m] = (ℤ/m)²` by `F̄_q^×/m = 0`, étale `H¹(Ē, μ_m) = (ℤ/m)²`; p = 2: `Pic/m = ℤ/m` → `H²(Ē, μ_m) = ℤ/m`, cokernel `Br(Ē)[m] = 0` | bijective for p ≤ 2; the p = i+1 injectivity clause is used and supplied | none |
| same, degenerate | X = ℙ¹ over F̄_q, weight 1 | p = 1: 0 on both sides (J = 0); p = 2: ℤ/m both sides | holds | none |
| NormResidueIsomorphism §7.3 as cited by the scope bullet, negative control | F = 𝔽_p(t), m = p | `μ_p` trivial: `H¹(F, μ_p) = 0`, `F^×/p ≠ 0` | excluded by "m invertible in F", as the README's contract says | none |

The rows of the previous review for untouched statements stand as in the previous review, of `1580e81`.

- Source locators checked against the text: none this round (no changed passage carries one).
- Cross-roadmap citations resolved at this head or on main: the four rows above (KTheoryFiniteLocalFields 3.0a, 3.0b; NormResidueIsomorphism 7.3, 7.4; SchemeKTheoryOperations 2.7, 4.5, 6.8, 6.9; MotivesAndAlgebraicCycles 4.4, 4.7, 4.8, 4.17).
- Record: no layer, heading or Lean declaration removed, retitled or added against the merge base.
- Fingerprints: the record classifies the twelve Layer 5 units (Layer 5, §§5.1–5.11) as editorial. Read against `main`: the only changes in Layer 5 are "§3.0a" → "§§3.0a and 3.0b" in §5.7, the `*Needs:*` lines of §§5.7 and 5.9 and the Dependencies; `main`'s §3.0a held the norm-residue comparison that §3.0b now holds. No hypothesis or conclusion changes and nothing more is required: editorial is right.
- Dependency check: `depcheck: 55 roadmaps, 204 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EllipticKTheory/Suggested.lean` gives six warnings, all `declaration uses sorry` (lines 80, 147, 155, 165, 210, 222). The automatic checks all passed; the file is unchanged, so the padding probe and signature comparison were not repeated.
- The pull request's text: its EllipticKTheory paragraph (ownership and contract sentences; §§5.7, 5.9 and the Layer 5 Dependencies cite §3.0b with §3.0a) agrees with the head, and its closing paragraph on the fingerprint record ("every other changed section of the eight roadmaps as editorial") agrees with the record for this folder. The `core = true` line is not a change against `main`, so the text need not state it. The diff outside the folders the pull request names as its own is empty.
- Overlaps: no other open pull request changes this roadmap, no cited id is dropped, no id is added twice, no second copy.

Overlap check: read KTheoryFiniteLocalFields (head), SchemeKTheoryOperations (head), K2SymbolsBrauer (main), ArithmeticKTheory (head) and NormResidueIsomorphism (head) at the sections this README cites. Shared objects, one owner each: the norm-residue comparison on Bloch's complexes, KTheoryFiniteLocalFields §3.0b; the Galois-symbol isomorphism and the Beilinson–Lichtenbaum theorem, NormResidueIsomorphism §§7.3–7.4; field diagonal and motivic-to-K towers, KTheoryFiniteLocalFields §3.0a; weight decompositions, SchemeKTheoryOperations §6.9. This roadmap owns none of them and states none again.

Source independence: changed passages only. The one changed line is a metadata key and has no source wording to compare (0 passages, 0 sources). Largest share: weibel, 64 of the README's source mentions, as in the previous review. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5 is Harder's theorem (Invent. Math. 1977) and the finite-field K-groups of Weibel's K-book VI.6.4–6.7. Layers 6–7 build the integral K₂ classes of Bloch (ICM 1978) used in Dokchitser–de Jeu–Zagier's tests of Beilinson's conjecture (2006) and in Dummigan–Golyshev–de Jeu–Kerr on the 2-part of Bloch–Kato (2026). This rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. The headlines rest on Weibel's K-book (AMS GSM 145, 2013, as recorded), Harder, Invent. Math. 42 (1977), and Bass–Milnor–Serre, Publ. IHÉS 33 (1967); the last two were verified from their GDZ and Numdam records. No cited author is the pull request's author.

## Not verifiable

- The sampled targets 1.2, 1.6, 2.3, 3.5, 3.8, 4.2, 4.6, 5.2, 5.6, 5.11, 6.5, 6.7, 6.9, 7.1 and 7.9 lie in text unchanged since the previous review and not affected by the change, so they were not re-checked in this incremental re-review.
- **bloch** and **young** are settled as waived, and **geisser-levine** and **grayson** as uncertified; they are cited as recorded.

## Source issues

- none

## For the human reviewers

- none
