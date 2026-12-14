# Review of AutomorphicGaloisRepresentations (pull request #3027 at ff48142)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `0d4c554`. The three changed lines add PhiGammaModulesAndIwasawaCohomology §6.4a to the *Needs:* of §§0.5 and 5.2 and to Layer 5's Dependencies, following this pull request's move of the filtered comparison `D_cris(V) ≅ N(V)/πN(V)` out of that roadmap's §6.0; §6.4a exists at this head and states what the two sections use, with hypotheses that cover the use, and the description records the re-citation. No finding; three small corrections (one for three untouched passages that still place the filtered reduction in §§6.0–6.1, two in unaffected untouched text) and one format note, none blocking. Nothing new is left for a human to decide.

## C01 — Three passages still say that PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 supply the filtered reduction, which this pull request moves to its §6.4a

A reader who follows these pointers finds, at this head, a §6.0 titled "Wach modules" that states existence, uniqueness, lattice recovery and the twist laws and refers to §6.4a for the comparison `D_cris(V) ≅ N(V)/πN(V)`; §6.1 only proves compatibility with it. The *Needs:* lines of §§0.5 and 5.2 and Layer 5's Dependencies were updated; these were not:

- the closing paragraph of the scope section (README lines 3480–3482): "The Wach construction, including dyadic primes, finite coefficients, lattice recovery and filtered reduction, belongs to PhiGammaModulesAndIwasawaCohomology §§6.0–6.1";
- the supplier contract "**Sections 6.0–6.1.**" under "From PhiGammaModulesAndIwasawaCohomology" (lines 3797–3805), whose list of what these sections supply includes "filtered crystalline reduction after inverting `p`";
- Layer 0's Dependencies (line 1188), "including PhiGammaModulesAndIwasawaCohomology §§6.0–6.1", although §0.5 of that layer now needs §6.4a.

Writing "§§6.0–6.1 and 6.4a" in each (and "Sections 6.0–6.1 and 6.4a" in the contract's label) makes them agree with the three changed lines.

## C02 — Untouched text: README §0.6, Sources line 1109: Skinner's §2.3.1 ends on p. 249, where §2.3.2 begins

The line gives "§2.3.1 pp. 247–248, §2.3.2 pp. 248–250". In Documenta Math. 14 the heading of §2.3.1 is on p. 247, that of §2.3.2 on p. 249 and that of §2.3.3 on p. 250. The line would read "§2.3.1 pp. 247–249, §2.3.2 pp. 249–250"; the range given for §2.3.3, pp. 250–251, is right.

## C03 — Untouched text: `Suggested.lean`, module docstring lines 12–13: the commits it names as pins are not the repository's pins

The docstring names Mathlib `1b1ccf4b…` and Tau Ceti `2fd255d9…`. At this head `lake-manifest.json` pins Mathlib `9a422c5b…` and Tau Ceti `f98bd9c3…`, and the file elaborates against those. "Against the pinned Mathlib and Tau Ceti", without hashes, would stay correct after the next library update.

## N01 — Two section ids this pull request adds to other roadmaps are also added by other open pull requests

AlgebraicModuliForArithmeticGeometry §7.10.3 and AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 are each added by this pull request and by another open one; the second to merge renumbers its addition and its citations. This roadmap cites neither id.

## Previous findings

The previous review of this folder read another revision of it (pull request #4629 at `6355df4`) and had no finding. Its two small corrections concern text this head carries unchanged from `main`:

- C01 (previous) — not repaired: line 1109 still reads "§2.3.1 pp. 247–248, §2.3.2 pp. 248–250"; untouched text, written again as C02.
- C02 (previous) — not repaired: the docstring still names the two commits; untouched text, written again as C03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.5 → PhiGamma §6.4a (filtered reduction mod `π`) | `T=ℤ_p(−1)`, basis `n=πe` | §0.5 Check: `φ(n)=qn`, `q mod π=p`, Frobenius `p`, jump 1. §6.4a Check: `φ(n)=qn∈qN∖q²N`, `Fil¹` spanned; `D_cris` basis `te`, `φ=p` | agree | none |
| §0.5 → §6.4a, trivial lattice, `p=2`, ramified `E` | `T=O_E`, `K=ℚ₂` | §0.5: `O_E[[π]]`, quotient `O_E`, Frobenius 1, height 0. §6.4a: jump 0 only; stated for `F=W(k)[1/p]`, no parity or coefficient restriction | covered | none |
| §0.5 hypotheses against §6.4a's | `K/ℚ_p` finite unramified, `E/ℚ_p` finite, every `p` | `K=W(k)[1/p]` with `k` finite, hence perfect; §6.4a takes `F`, `V`, `N(V)` as in §6.0 (`k` perfect, `E` finite) | §6.4a is at least as general | none |
| §5.2 `D_cris` of `M_f` through `N(T)/π` after inverting `p` | `Δ`, `k=12`, `p=2` | `X²+24X+2048`: root product `2¹¹`, Newton slopes 3 and 8, sum 11; Hodge degrees 0, 11, sum 11; Newton above Hodge | consistent with §6.4a's filtered comparison | none |
| §5.2 "integral quotient is not `D_cris`" | `T` against `pT` | §6.0: `N(pT)=pN(T)`, `N(V)` unchanged; so `N(T)/π` depends on `T`, `D_cris(V)` does not; §6.4a compares `N(V)/π` only | agree | none |
| §6.4a's own route (cited section) | `V=ℚ_p(−1)` | §6.4: `d=te=(t/π)·πe`, elementary divisor `(t/π)¹`; reduction mod `π`: `t/π ↦ 1`, so `d ↦ n` | deduction from §6.4 (1)–(2) holds on the instance | none |
| C01: scope and contract sentences | title and body of §6.0 at head and on `main` | `main`: "6.0 Wach modules and filtered crystalline reduction", comparison in body. Head: "6.0 Wach modules", comparison "stated in §6.4a" | three passages out of date | C01 |
| §0.6 Sources, Skinner §§2.3.1–2.3.3 | printed pages of the three headings | §2.3.1 p. 247 (Skinner line 261), §2.3.2 p. 249 (line 361), §2.3.3 p. 250 (line 417); running heads 246, 248, 250 at lines 214, 303, 394 | one page slip | C02 |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7, untouched) | elaboration at the pins | elaborates; only warning `declaration uses sorry` at line 89 | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5 | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 | yes, at this head (the pull request's own folder; on `main` too) | yes: embedded lattice, uniqueness, interval twist, base and coefficient change | unchanged item |
| §0.5 | PhiGammaModulesAndIwasawaCohomology §6.4a | yes, at this head (added by this pull request) | yes: `D_cris(V) ≅ N(V)/πN(V)` with `Fil^i={x : φ(x)∈q^iN(V)}` | changed |
| §0.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.26(ii) | yes, `main` | yes: `N(T)` against `M_KR(T)`, `p>2`, non-positive weights | unchanged item |
| §0.5 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, `main` (all 16 headings) | crystalline periods and invariant functor | unchanged item |
| §5.2 | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 and 6.4a | yes, at this head | yes, as above | changed |
| §5.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.26(ii) | yes, `main` | yes | unchanged item |
| Layer 5 Dependencies | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 and 6.4a | yes, at this head | yes | changed |
| Layer 5 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.3–R07.4 | yes, `main` | layer citations | unchanged item |

- Change: 3 README lines (1074, 2491, 2558), each adding "and 6.4a"; no heading, layer, statement or Lean declaration added, removed or retitled (8 layers at the merge base, 8 at the head).
- Cross-roadmap citations resolved: 8 rows above. PhiGammaModulesAndIwasawaCohomology §§6.0, 6.1, 6.4, 6.4a read at this head and §6.0 on `main`; that README does not name this roadmap, and §6.4a's *Needs:* names its own §§6.0, 6.4 and PadicPeriodRings only, so no cycle.
- Source locators: Skinner (Documenta Math. 14) headings of §§2.3.1–2.3.3 re-read for C02. The seeded sample: none of its fifteen targets lies in the changed lines or in the passages they affect.
- Dependency check: `depcheck: 24 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note of form on `import Mathlib`). `lake env lean` on `Suggested.lean`: the only warning is `declaration uses sorry` at line 89. Pins: Mathlib `9a422c5`, Tau Ceti `f98bd9c`.
- Pull request text: read from the live description. It says that §6.0 is retitled "Wach modules", that the filtered comparison is stated in §6.4a, and that "AutomorphicGaloisRepresentations §§0.5 and 5.2 … cite §6.4a for the filtered comparison"; this agrees with the head. No sentence about this folder is contradicted and no change to it is unstated. Files changed outside the folder all lie in folders the pull request owns.
- The padding probe and the downstream-use check were not repeated: no statement and no Lean declaration changed.

Overlap check: read PadicFamilies, ClassicalSerreModularity and QuaternionicModularForms (on `main`); the change adds one citation of PhiGammaModulesAndIwasawaCohomology §6.4a and shares nothing new. Owner of the Wach construction and its filtered reduction: PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 and 6.4a, cited and not restated. The one other open pull request that changes this folder merges cleanly with this head; the conflict the overlap data reports with another lies in a different folder.

Source independence: changed passages only: the 3 changed lines hold only another roadmap's section ids, compared with that roadmap's headings; no source wording is involved. Largest share of locators as in the earlier reviews: Carayol. The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the roadmap's targets are the Galois representations of modular and Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986 (existence, compatibility away from ℓ), Scholl 1990 (motives), Saito 1997/2009 and Kisin 2008 (compatibility at ℓ), Skinner 2009 (remaining cases). Rests on the README's summary and sources.

## Not verifiable

- Berger–Wach 2004, Theorem III.4.4 and Corollary III.4.5, the source PhiGammaModulesAndIwasawaCohomology §6.4a gives for the filtration: not re-read here; it is a locator of that roadmap, whose review covers it.
- The description's tree-wide counts (49 roadmaps, 196 sections) were not recomputed; they state nothing about this folder.

## Source issues

- none

## For the human reviewers

- none
