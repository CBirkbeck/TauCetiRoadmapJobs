# Review of ShimuraCompactifications (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `90c0e11`, which arrive through the merge of `main` and correct supplier section numbers only: algebraic-space descent is now cited as SchemeAndStackFoundations §1.14a, the fractional valuation bound as AdicSpacesPartIII §R2.4, and the comparison with thickening systems as its §F0.6. Each corrected number names the section that states what is used, and no statement changed. No finding; one small correction is carried over and there is one format note, neither blocking, and nothing is left for a human to decide.

## C01 — §7.35 is the Siegel case of the multichain PEL moduli that PELModuliPartII on `main` asks of this roadmap

Carried over unchanged from the previous reviews. PELModuliPartII on `main` still declares `gap:bad-prime-projectivity` on ShimuraCompactifications for PEL moduli with polarized lattice multichains at bad primes, and the route of §7.35 does not use that the order is `ℤ`. Stated for a PEL datum with a self-dual periodic multichain of `O_B`-lattices, with the Siegel statement as its first Check, the unit would serve both consumers. Offered, not required.

## N01 — The *Needs:* line of 7.3 lists its SchemeAndStackFoundations sections out of order

In the *Needs:* line of 7.3 (line 2351) the list reads "§§1.14a, 1.6, 1.20, 1.21 and 1.22", with a parenthesis that glosses them in that order; "§§1.6, 1.14a, 1.20, 1.21 and 1.22 (étale quotients, descent of algebraic spaces, …)" would read in the supplier's order.

## Previous findings

- The previous report had no finding (R).
- C01 (multichain generality of §7.35) — not repaired; stands as C01 above (not blocking).

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.9 *Needs:* now names SchemeAndStackFoundations §1.14a | descent of a finite-type algebraic space along `Spec E′ → Spec E`, `E′/E` finite Galois | covering has 1 member (countable) and the datum is of finite type: both sufficient conditions of §1.14a's effectivity (Stacks 0ADV) hold; §1.24 gives the Galois form | §1.14a states what Pink 12.5's algebraic-space descent uses | none |
| 7.3 *Needs:*: §1.14a replaces §1.2 for "descent of algebraic spaces" | headings and statements of §§1.2 and 1.14a | §1.2 = fppf descent of separated locally quasi-finite morphisms only; §1.14a = fppf sheaf that is fppf-locally an algebraic space is one | the gloss now matches the cited section; before, it did not | none |
| 8.48: fractional-valuation-bound cited at AdicSpacesPartIII §R2.4 | `q=1/2`, `K=ℚ_p`, `g=p`; representatives `1/2=2/4`; lifts differing by `pR`, `ε<1` and `ε=1` | `|f|≤|p|^{1/2}` means `v(f²)≤v(p)`; `v(f⁴)≤v(p²)` is equivalent (squaring strictly increasing). `ε<1`: `|p|<|p|^ε`, condition unchanged; `ε=1`, `Ha=0`, lift `p`: `|p|≥|p|` true, `|0|≥|p|` false | target sits under §R2.4 (between headings R2.4 and R2.5); hasse-domain under §R2.10; 8.48's `ε<1` is needed | none |
| Contract entry: comparison with thickening systems at §F0.6 | location of formal-scheme-carrier-comparison in AdicSpacesPartIII | under heading F0.6 (after "F0.6 coherent formal modules", before "F0.7"); §F0.3 has colimit-of-thickenings but not the comparison with SchemeAndStackFoundations' carrier | entry true as corrected | none |
| 8.55 (the one Lean statement; file untouched) | elaboration at this head | one `sorry` warning, line 42; no other message | unchanged | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `90c0e11`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.9 | SchemeAndStackFoundations §§1.1, 1.2, 1.14a, 1.24 | yes | yes: descent of quasi-coherent modules and sheaves; quasi-finite descent; fppf descent of algebraic spaces with effectivity for countable or finite-type data; Galois descent | §1.14a read in full |
| 2.9 | ShimuraVarieties §§4.12, 8.1, 8.8; ComplexComparisonPartII C4.4 | yes | yes (uniqueness of canonical models; canonical towers; holomorphic maps out of proper schemes) | text unchanged; headings resolved |
| 7.3 | SchemeAndStackFoundations §§1.14a, 1.6, 1.20, 1.21, 1.22 | yes | yes: algebraic-space descent, quotients by étale equivalence relations, properties of morphisms of stacks, quotient stacks, quasi-coherent modules on stacks | headings match the gloss |
| 7.3 | ArakelovGeometryAndAbelianHeights §5.0a; PELModuli M2.8, M3.6, M4.3 | yes | yes | text unchanged; headings resolved |
| 8.48 | AdicSpacesPartIII F0, §R2.4 (fractional-valuation-bound), §R2.10 (hasse-domain) | yes | yes: bounds `|f|≤|g|^q` for rational `q` without an element `g^q`; Hasse domains `X(ε)` with well-definedness for lifts | both targets read at their place |
| 8.48 | HilbertModularVarietiesAndShimuraCurves H2 | yes | yes (Layer H2, ordinary neighbourhoods) | text unchanged |

- Source locators checked against the text: none new; the diff adds no source locator.
- Cross-roadmap citations resolved: 17, in SchemeAndStackFoundations and AdicSpacesPartIII as they are on `main` (this pull request does not change either), and by heading in ShimuraVarieties, ComplexComparisonPartII, ArakelovGeometryAndAbelianHeights, PELModuli, HilbertModularVarietiesAndShimuraCurves.
- Every other occurrence in the README of §1.14a, §R2.4, §R2.10 and §F0.6 was read: 8.48's *Needs:*, the two contract entries and the hasse-domain citation of 7.24 agree with each other.
- Library declarations opened: none; the diff touches no Lean statement and no library name.
- The pull request's text: the 16 lines are `main`'s own correction, merged in; the folder's change against `main` is still the 229 added lines of §§7.35–7.36 and their list entries, as the description's table and supplier sentence say. No sentence contradicts this head.
- Record: no heading, layer or item removed or retitled; eight lines replaced in place.
- Automatic checks: all passed on the worker's run. Dependency check: `depcheck: 37 roadmaps, 178 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Elaboration of `Suggested.lean`: one `sorry` warning (line 42), nothing else.
- Seeded sample: none of its fifteen targets (1.1, 1.4, 2.3, 2.6, 4.2, 6.8, 7.9, 7.13, 7.16, 7.28, 8.15, 8.17, 8.26, 8.30, 8.33) lies in a changed passage (2.9, 7.3, 8.48, two contract entries).

Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties and HodgeTateAndCanonicalSubgroups (scope, as in the previous review), and by object SchemeAndStackFoundations and AdicSpacesPartIII. Fppf descent of algebraic spaces: SchemeAndStackFoundations §1.14a, cited here. Fractional valuation bounds and Hasse domains: AdicSpacesPartIII §§R2.4 and R2.10, cited here. Nothing else is shared by the changed passages; no id this README cites is dropped by an open pull request, and the one other open pull request touching this folder merges cleanly with it.

Source independence: changed passages only; the 8 changed lines are supplier section numbers and one regrouped clause of a contract entry, with no prose taken from a source (0 passages to compare, 0 shared). Largest share of the README's locators: Pink; contents not compared, since the change adds, removes and reorders no layer.

Research link: §7.35 is the chain-level Siegel moduli scheme in which Kisin–Pappas–Zhou (2026, Theorem 7.1.8) form parahoric Hodge-type models; §7.36 is Madapusi Pera's (2019) compactification of normalized Hodge-type models, with its local theorem and component corollary, used by ShimuraVarietiesPartII for irreducible special fibres. Rests on the README and on MP19 pp. 3, 57–63 and 73.

## Not verifiable

- The fifteen targets of the seeded sample lie in untouched text; none falls in the changed passages, and their locators were not opened in this review of the change.

## Source issues

- **Misprint** in MP19 at Proposition 1.3.5(1), p. 14: the source says the weight-one step of the log Dieudonné crystal is the Dieudonné crystal of the semi-abelian part; it should be that the quotient by the weight-zero step is, as A.1.10 uses it; affects nothing.

## For the human reviewers

- none
