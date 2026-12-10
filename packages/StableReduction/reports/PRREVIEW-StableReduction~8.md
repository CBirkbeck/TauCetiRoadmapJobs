# Review of StableReduction (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `88b1f7a`. The change adds §8.8, Deligne–Mumford's theorem that `H¹(C, ω^{⊗n})` vanishes for `n ≥ 2` and that `ω^{⊗3}` is very ample on a stable curve over an algebraically closed field, plus one line under Downstream consumers. The statement agrees with Deligne–Mumford, Theorem 1.2 on printed p. 77. Its three Checks are true when computed, the added consumer line is true of StableReductionPartII at this head, and no other roadmap or pinned library states the result. There are no findings; two small corrections (the source gives very ampleness for every `n ≥ 3`, and the sentence "it is not derived in this section" leaves the proof's status and inputs open) and no format notes; nothing is left for a human to decide.

## C01 — §8.8 states very ampleness only for `ω^{⊗3}`, but the theorem it cites proves it for every `ω^{⊗n}` with `n ≥ 3`

As written, the unit is narrower than its source, and a later consumer that needs `ω^{⊗4}` cannot get it from the tricanonical case. Tensoring the very ample `ω^{⊗3}` with a globally generated power gives every `n ≥ 5`, but not `n = 4`: `ω` itself has a base point at a separating node. For example, on two elliptic curves joined at a point `p`, `ω` restricts to `𝒪_{Eᵢ}(p)` on each curve, and every section of that sheaf vanishes at `p`. Deligne–Mumford, Theorem 1.2 (printed p. 77, the locator §8.8 gives) states the vanishing for `n ≥ 2` and very ampleness for `n ≥ 3`.

One option is to state the second bullet (line 1338) for every `n ≥ 3`, with `H⁰(C, ω^{⊗n})` in the evaluation map. The title, the genus-two Check and StableReductionPartII's use (`n = 3`) stay as they are.

## C02 — "it is not derived in this section" does not say whether §8.8 is to be proved, and the *Needs:* line omits what the proof uses

The other units of Layer 8 ask for a proof and name its inputs. After the sentence on line 1342, an implementer cannot tell whether §8.8 is a target or a fact taken as given. The *Needs:* line (§2.3, §3.2) also leaves out the componentwise degree formula of §2.4, which the proof at the locator rests on. Deligne–Mumford's proof (pp. 77–78) needs three facts:

- the restriction of `ω` to a component, which is §2.4;
- duality for `ω`, which is §2.3 through the contract J-B / SR-2;
- a check that every space of sections of a twist of `ω^{1−n}` by two points vanishes, made at a node on the blowup there.

A possible repair is: "Prove it as Deligne–Mumford prove Theorem 1.2 (pp. 77–78): `ω` has positive degree on every component (§2.4), so the duality of §2.3 gives the vanishing and separates points and tangent vectors", with *Needs:* §§2.3–2.4, §3.2.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §8.8 (i): `H¹(C, ω^{⊗n}) = 0`, `n ≥ 2` | `E₁ ∪_p E₂`; smooth genus 2; nodal cubic; genus 2 plus rational tail `T`, `n = 2` | `deg ω^{⊗(1−n)}\|_{Eᵢ} = 1 − n < 0`, so `h¹ = 0`; `deg ω² = 4 > 2`; cubic: `h¹(ω^n) = h¹(𝒪) = 1`; tail: `h¹(ω²) = h⁰(𝒪_T) = 1` | true; `g ≥ 2` and no tails both needed | none |
| §8.8 (ii): `ω^{⊗3}` very ample | smooth genus 2; `E₁ ∪_p E₂`; elliptic–bridge–elliptic | `deg 6 ≥ 2g + 1 = 5`, `h⁰ = 5`; `h⁰ = 6 + 1 − 2 = 5`, degree 3 on each `Eᵢ`; bridge mapped to a point | true for stable curves, fails off them | C01 |
| Projective space of quotients | `V ⊗ 𝒪_C ↠ L` | defines `C → Proj Sym V`, rank-one quotients of `V`; a lines convention would need `V^∨` | correct | none |
| Hypotheses against the source | DM Definition 1.1 (dm lines 76–82) and §1.5, §3.2 | DM: smooth rational components meet the rest in more than 2 points; here: no tail (1 branch), no bridge (2) | agree for connected `g ≥ 2` | none |
| Check 1 (genus two) | `n = 3`, `n = 2` | `h⁰(ω³) = 5`, image in `ℙ⁴` of degree 6; `h⁰(ω²) = 3`; quartic has `pₐ = 3·2/2 = 3 ≠ 2` | true | none |
| Check 2 (sharpness at `n = 1`) | any stable `C` | `h¹(ω) = h⁰(𝒪_C) = 1` by DM fact c) (dm line 103), the duality of J-B / SR-2 | true | none |
| Check 3 (rational bridge) | `E₁ ∪ E ∪ E₂` | `deg ω\|_E = −2 + 2 = 0`, `deg ω\|_{Eᵢ} = 1`, total `2 = 2g − 2`; `ω³\|_E ≅ 𝒪_E` | true: `E` is contracted | none |
| Locator: DM Theorem 1.2, p. 77 | dm lines 98, 105–106; proof to line 154 (p. 78) | `g ≥ 2`, `k` algebraically closed; vanishing for `n ≥ 2`, very ample for `n ≥ 3` | correct; source wider for (ii) | C01 |
| §8.8 sentence on §8.1 | §8.1 (line 1216); Stacks Lemma 53.23.6 (0E3L), curves lines 2720–2727 | §8.1 and 0E3L: `ω^{⊗m}` globally generated, `m ≥ 2`, tail-free; neither states an embedding or `H¹` vanishing | true; §8.8 states nothing already stated | none |
| Added consumer line (1787–1788) | StableReductionPartII at this head, lines 251, 257, 261, 265, 271, 7208 | §1.2 uses very ampleness and `H¹(ω³) = 0`; §1.3 uses very ampleness and the `m ≥ 2` vanishing | true; names only the consumer and §8.8 | none |
| `Suggested.lean` (unchanged) | elaborated, `#check @` of its three theorems | three `sorry` warnings (lines 61, 79, 104); types as at `88b1f7a` | stands; §8.8 needs ω of a nodal curve, absent at the pins | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.8 | StableReduction §2.3 | yes, line 434 | yes | invertible `ω` for nodal (Gorenstein) curves; trace and duality through contract J-B / SR-2 (line 2158) |
| §8.8 | StableReduction §3.2 | yes, line 611 | yes | stable family; tails and bridges as in §1.5 |
| Downstream consumers, line 1787 | StableReductionPartII §§1.2–1.3 (this pull request) | yes, lines 245, 259 | yes | both cite §8.8 in their routes and *Needs:* lines; the use is `n = 3` on geometric stable fibres |

- Previous review of this folder: no finding and no open small correction; nothing to repair.
- Source locators checked against the text: one in the changed text (Deligne–Mumford Theorem 1.2, printed p. 77, dm lines 105–106, proof to line 154). Also read, for the hypotheses and for duplication: DM Definition 1.1 (dm lines 76–82), and Stacks Lemmas 53.23.6 (0E3L) and 53.25.3 (0E8X: `ω^{⊗3}` very ample with `H¹ = 0` over any field), curves chapter lines 2720–2727 and 3028–3030.
- Library at the pins: `TauCeti.tricanonicalHilbertPolynomial` (`TauCeti/AlgebraicGeometry/Curves/StableReduction/TricanonicalPolynomial.lean`) is only the numerical polynomial. Neither pinned library has a stable-curve predicate or a very-ampleness statement for curves (searched `tricanonical`, `VeryAmple`, `StableFamily`).
- Cross-roadmap citations resolved: six mentions of §8.8 in StableReductionPartII at this head. The main-branch contract they replace (StableReductionPartII on main, line 7207) asked for exactly §8.8's two clauses at `n = 3`.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 29 roadmaps, 138 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Nothing changed outside the folders the pull request names.
- Placement: `8.8` occurs nowhere in the README at `88b1f7a`. The unit follows §8.7 and precedes `### Examples`. No old line changed, and the added text holds no record line, gap or HTML comment.
- Seeded sample: none of the fifteen sampled targets lies in or is affected by the changed text.
- Downstream use: StableReductionPartII §1.2's fibre input, 4 clauses: stable curve over an algebraically closed field → §3.2; invertible `ω` → §2.3; `H¹(ω^{⊗3}) = 0` → §8.8 (i); surjective evaluation and closed immersion → §8.8 (ii).

Overlap check: read SchemeAndStackFoundations (main), JacobianChallenge (main), AnalyticStableMaps (main), AlgebraicGromovWittenTheory (open), AbelianVarietiesOverFiniteFields (open) and StableReductionPartII (this pull request). Only §8.8 here states the tricanonical embedding of a stable curve. SchemeAndStackFoundations `level_structure_cover_ample` uses tricanonically embedded fibres without stating the embedding. AbelianVarietiesOverFiniteFields §10.6 uses it for smooth curves only, from degree bounds. StableReductionPartII cites §8.8.

Source independence: changed passages only; 5 passages compared with 2 sources (dm Theorem 1.2 and its proof, pp. 77–78; Stacks Lemma 53.25.3). Nothing is shared beyond the forced hypothesis "stable curve of genus g over an algebraically closed field". The largest share is the Stacks Project, 72 of about 96 locators. The diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: §8.8 is Deligne–Mumford (1969), Theorem 1.2, the tricanonical embedding behind their Hilbert-scheme construction of the moduli of stable curves (dm pp. 77–78), consumed by StableReductionPartII §§1.2–1.3. The roadmap's headlines are the stable reduction theorems of Artin–Winters (1971) and Deligne–Mumford (1969, Corollary 2.7). This rests on the README and dm.

## Not verifiable

- none: the one locator in the changed text was read from the copy on one author's own page.

## Source issues

- none

## For the human reviewers

- none
