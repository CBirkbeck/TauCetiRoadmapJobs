# Review of StableReduction (pull request #5304 at 2c3a763)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `88b1f7a`. The change adds §8.8, Deligne–Mumford's theorem that `H¹(C, ω^{⊗n})` vanishes for `n ≥ 2` and that `ω^{⊗3}` is very ample on a stable curve over an algebraically closed field, plus one line under Downstream consumers; the folder's text is the one the previous review read. The statement agrees with Deligne–Mumford, Theorem 1.2 on printed p. 77, its three Checks are true when computed, the consumer line is true of StableReductionPartII at this head, and no other roadmap or pinned library states the result. There are no findings; two small corrections (the unit is narrower than its sources, and "it is not derived in this section" leaves the proof's status and inputs open) and no format notes; nothing is left for a human to decide.

## C01 — §8.8 states very ampleness only for `ω^{⊗3}` over an algebraically closed field, while its sources give every `n ≥ 3`, and the tricanonical case over any field

As written the unit is narrower than what the cited theorem proves, so a later consumer that needs `ω^{⊗4}` cannot take it from here. Tensoring the very ample `ω^{⊗3}` with a globally generated power (§8.1, `m ≥ 2`) reaches every `n ≥ 5` but not `n = 4`: `ω` itself has a base point at a separating node (on two elliptic curves joined at `p`, `ω` restricts to `𝒪_{Eᵢ}(p)`, all of whose sections vanish at `p`). Deligne–Mumford, Theorem 1.2 (printed p. 77, the locator §8.8 gives) states the vanishing for `n ≥ 2` and very ampleness for `n ≥ 3`. Separately, Stacks Lemma 53.25.3 (tag 0E8X), in the chapter §8.1 already cites, gives very ampleness of `ω^{⊗3}` and `H¹(ω^{⊗3}) = 0` over an arbitrary field `k` when `H⁰(C, 𝒪_C) = k`, the genus is at least two and `ω` is ample.

One option is to state the second bullet (line 1338) for every `n ≥ 3`, with `H⁰(C, ω^{⊗n})` in the evaluation map; a sentence recording the form over a general field, with the Stacks locator, would also fit the roadmap's other units over a field. The title, the genus-two Check and StableReductionPartII's use (`n = 3`, geometric fibres) stay as they are.

## C02 — "it is not derived in this section" does not say whether §8.8 is to be proved, and the *Needs:* line omits what the proof uses

The other units of Layer 8 ask for a proof and name its inputs. After the sentence on line 1342 an implementer cannot tell whether §8.8 is a target or a fact taken as given, and the *Needs:* line (§2.3, §3.2) covers the statement only. Deligne–Mumford's proof (pp. 77–78) uses the degree of `ω` on each component, which is §2.4; duality for `ω`, which is §2.3 through the contract J-B / SR-2; and a vanishing of sections of `ω^{1−n}` twisted by two points, checked at a node on the blowup there.

A possible repair: "Prove it as Deligne–Mumford prove Theorem 1.2 (pp. 77–78): `ω` has positive degree on every component (§2.4), so the duality of §2.3 gives the vanishing and separates points and tangent vectors", with *Needs:* §§2.3–2.4, §3.2.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §8.8 (i): `H¹(C, ω^{⊗n}) = 0`, `n ≥ 2` | `E₁ ∪_p E₂`; smooth genus 2; nodal cubic (`g = 1`); genus 2 plus rational tail `T`, `n = 2` | `deg ω^{1−n}\|_{Eᵢ} = 1 − n < 0`, dual `H⁰ = 0`; `deg ω² = 4 > 2`; cubic: `h¹(ω^n) = h¹(𝒪) = 1`; tail: `deg ω^{−1}\|_T = 1`, `h¹(ω²) ≥ 1` | true; `g ≥ 2` and no tails both needed | none |
| §8.8 (ii): `ω^{⊗3}` very ample | smooth genus 2; `E₁ ∪_p E₂`; elliptic–bridge–elliptic | `deg 6 ≥ 2g + 1 = 5`, `h⁰ = 5`; degree 3 on each `Eᵢ`, `h⁰ = 6 + 1 − 2 = 5`; bridge has `deg ω = 0`, contracted | true on stable curves, fails off them | C01 |
| Projective space of quotients | `V ⊗ 𝒪_C ↠ L` | gives `C → Proj Sym V`, rank-one quotients of `V`; a lines convention would need `V^∨` | correct | none |
| Hypotheses against the source | DM Definition 1.1 (dm lines 76–82); §1.5, §3.1, §3.2, Convention 5 | DM: smooth rational component meets the rest in more than 2 points; here: no tail (1 branch), no bridge (2), connected, `g ≥ 2` | agree | none |
| Check 1 (genus two) | `n = 3`, `n = 2` | `h⁰(ω³) = 6 + 1 − 2 = 5`, degree 6 in `ℙ⁴`; `h⁰(ω²) = 3`; plane quartic has `pₐ = 3 ≠ 2` | true | none |
| Check 2 (sharpness at `n = 1`) | any stable `C` | `h¹(ω) = h⁰(𝒪_C) = 1` (dm line 103, fact c) | true | none |
| Check 3 (rational bridge) | `E₁ ∪ E ∪ E₂` | genus `1 + 1 + 0 + (2 − 3 + 1) = 2`; `deg ω\|_E = −2 + 2 = 0`, `deg ω\|_{Eᵢ} = 1`, total `2 = 2g − 2`; `ω³\|_E ≅ 𝒪_E` | true: `E` is contracted | none |
| Locator: DM Theorem 1.2, p. 77 | dm lines 98, 105–106; proof to line 154 (p. 78) | `g ≥ 2`, `k` algebraically closed; vanishing `n ≥ 2`, very ample `n ≥ 3` | correct; source wider for (ii) | C01 |
| §8.8 sentence on §8.1 (sampled target 8.1) | §8.1; Stacks Lemmas 53.23.5–53.23.6 (curves lines 2696–2702, 2720–2727), 53.25.3 (lines 3028–3030) | 53.23.6: `ω^{⊗m}` globally generated, `m ≥ 2`, after contracting tails; 53.25.3: `ω³` very ample, any field | true; §8.1 states no embedding | C01 |
| Added consumer line (1787–1788) | StableReductionPartII at this head, lines 251, 257, 261, 265, 271, 7208 | §1.2 uses very ampleness and `H¹(ω³) = 0`; §1.3 very ampleness and the `m ≥ 2` vanishing | true; names only the consumer and §8.8 | none |
| `Suggested.lean` (unchanged) | elaborated at this head | three `sorry` warnings (lines 61, 79, 104), nothing else; elaborated types as at `88b1f7a` | stands; §8.8 needs `ω` of a nodal curve, absent at the pins | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.8 | StableReduction §2.3 | yes | yes | invertible `ω` for nodal (Gorenstein) curves; duality through contract J-B / SR-2 |
| §8.8 | StableReduction §3.2 | yes | yes | stable family; tails and bridges as in §1.5 |
| Downstream consumers, line 1787 | StableReductionPartII §§1.2–1.3 (this pull request) | yes | yes | both cite §8.8 in their routes and *Needs:* lines; the use is `n = 3` on geometric stable fibres |

- Previous review of this folder (two small corrections, no finding): the folder is unchanged since the head it read, so C01 and C02 stand as offered; nothing blocking was open.
- Source locators checked against the text: one in the changed text (Deligne–Mumford Theorem 1.2, printed p. 77, dm lines 105–106, proof to line 154), and DM Definition 1.1 (dm lines 76–82); Stacks Lemmas 53.23.5, 53.23.6 and 53.25.3 for §8.1 and for duplication. The locator "Theorem 1.2, p. 77" is the one StableReductionPartII §1.2 already gives on main.
- Library at the pins: `tricanonical` occurs only in `TauCeti/AlgebraicGeometry/Curves/StableReduction/TricanonicalPolynomial.lean` (the numerical polynomial); neither pinned library has a very-ampleness statement for curves (searched `tricanonical`, `VeryAmple`).
- Cross-roadmap citations resolved: six mentions of §8.8 in StableReductionPartII at this head, replacing the contract its README on main states at line 7207; the tools found no unresolved cross-roadmap citation.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: `sorry` the only warning. The pull request changes nothing outside the folders it names.
- Placement: `8.8` occurs nowhere in the README at `88b1f7a`; the unit follows §8.7 and precedes `### Examples`; the diff is 30 insertions and no deletion; the added text holds no record line, gap or hidden text. Layers at the merge base: 12, all kept with their titles.
- Seeded sample: of the fifteen sampled targets only §8.1 touches the changed text (§8.8 cites it); its Stacks locator 53.23.6 was read and supports what §8.8 says of it. The others lie in untouched, unaffected text.
- The pull request's text: its New units table lists `StableReduction | §8.8 | StableReductionPartII`, which is what the head shows; no sentence about this folder is contradicted.
- Downstream use: StableReductionPartII §1.2's fibre input, 4 clauses: stable curve over an algebraically closed field → §3.2; invertible `ω` → §2.3; `H¹(ω^{⊗3}) = 0` → §8.8 (i); surjective evaluation and closed immersion → §8.8 (ii).

Overlap check: read SchemeAndStackFoundations (main), JacobianChallenge (main), AnalyticStableMaps (main), AlgebraicGromovWittenTheory (open) and StableReductionPartII (this pull request); nothing shared. Only §8.8 states the tricanonical embedding of a stable curve: SchemeAndStackFoundations and ModularCurvesPartII use tricanonically embedded fibres without stating the embedding, AbelianVarietiesOverFiniteFields §10.6 and AlgebraicCurves treat smooth curves and function fields only, and StableReductionPartII cites §8.8.

Source independence: changed passages only; 5 passages compared with 2 sources (dm Theorem 1.2 and its proof, pp. 77–78; Stacks Lemma 53.25.3), none shared beyond the forced hypothesis "stable curve of genus g over an algebraically closed field"; largest share the Stacks Project, about 72 of 96 locators; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: §8.8 is Deligne–Mumford (1969), Theorem 1.2, the tricanonical embedding behind their Hilbert-scheme construction of the moduli of stable curves, consumed by StableReductionPartII §§1.2–1.3. The roadmap's headlines are the stable reduction theorems of Artin–Winters (1971) and Deligne–Mumford (1969, Corollary 2.7). Rests on the README and dm.

## Not verifiable

- none: the one locator in the changed text was read in the Numdam copy of the article.

## Source issues

- none

## For the human reviewers

- none
