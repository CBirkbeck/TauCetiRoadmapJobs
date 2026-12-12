# Review of AnalyticNumberTheoryPartI (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 58 lines changed since `a918dfc`. Accepted: the one finding of the previous review is repaired, since Linnik's theorem now has one statement (§1.10, `linnik_least_prime`) and §1.7b is its second route, with a correct equivalence of the two forms; the small correction and both format notes are repaired as well. The two passages that arrived from `main` (the paired Hadamard theorem split into §§0.29–0.29c, the reordered close of §3.23e) are sound. There are no findings, no small corrections and no format notes; one licence question remains for a human.

## Previous findings

- R01 — repaired: "This is the theorem of §1.10 in an equivalent form … This section is the second route to it" (§1.7b); `exists_prime_modEq_le` is gone from `Suggested.lean`, its docstring and the scope paragraph.
- C01 — repaired: the description now says the roadmap "gains §1.4e …, §1.6a …, §1.7a …, §1.7b … and §2.42a", and that §1.7b adds no declaration beside `linnik_least_prime`.
- N01 — repaired: "[117], Theorem 5.26" (§0.6) and "[117], Theorem 5.27" (§0.18); the reference entry [117] lists both theorems.
- N02 — repaired: "[LFunctions §§5.1, 6.1, 6.2, 6.5, 6.6, 6.12, 7.1 and 7.3][R9]; [GlobalNumberFields Layer 9][R19]" (§2.42a).

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | §1.7b, equivalence with §1.10, direction §1.10 ⇒ §1.7b | `C=10, L=15, q=3`; `q=100`; `C<1` | `q=3`: `10·3^15=3^(15+log10/log3)`, equality, `A≈17.10`; `q=100`: `10·100^15=100^15.5≤100^17.1`; `C<1` replaced by 1 | true; `C≥1` needed and stated |
| B | §1.7b, direction §1.7b ⇒ §1.10 with `L=A`, `C=max(1,3·2^(−A))` | `m=2`; `m≥3`; `A=1`; `A=17` | `m=2`: `a` odd, `p=3≤C·2^A` since `C·2^A≥3`; `m≥3`: `p≤m^A≤C m^A`; `A=1`: `C=3/2`, bound 3; `A=17`: `C=1` | true |
| C | §1.7b statement against its consumers' use | ThetaChainsOnDefiniteUnitaryGroups 2.7; RieszSumsOverPrimesAndExceptionalZeros 1.7b | both cite §1.7b for "absolute `A`, least prime `≤q^A`"; §1.7b still states exactly that | citations stay valid |
| D | §0.29c strict positivity (moved from §0.29, wording unchanged) | `cosh z`; `1+z²`; `z³(1+z²)`; `−cosh z` | coefficients `1/(2j)!>0`; fourth derivative 0 (polynomial, excluded); `m=3`: degrees 3, 5 positive, degree 1 zero; `−cosh`: negative, fails eventual positivity | true; hypotheses each needed |
| E | §§0.29–0.29c, order of needs | §0.29; §0.29a; §0.29b; §0.29c | §0.29 needs ZerosOfLFunctions 0.1–0.2 only; §0.29a needs §0.22, §0.29; §0.29b needs §0.29a; §0.29c needs §0.29, §0.29a | no cycle (before: §0.29 ↔ §0.29a) |
| F | §2.42a, norm-power Check against the cited LFunctions §§6.5, 6.6 | `N^m` over `ℚ`, `m=1` | `σ=m`; `L(s)=ζ(s−1)`, zeros in `1<Re s<2`, line `3/2=σ+1/2`; LFunctions §6.5 continues from `Re s>1+σ` | consistent |
| G | §0.18 locator line, [47] Theorem 5, (26) and [117] Theorem 5.27 | the preprint text held | `bennettsiksek2020` line 795 states Theorem 5 with display (26); line 794 names Theorem 5.27 of Iwaniec–Kowalski as the standard form | locators right (printed page not checked) |

The rows of the previous reviews for the statements this change does not touch stand as in the previous review, of `a918dfc`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.29 | ZerosOfLFunctions 0.1–0.2 | yes (§0.1 The order predicate, §0.2 The entire completion) | yes: `OrderLE f A` as `f=O(exp‖s‖^(A'))` for every `A'>A`, the notion of the growth equivalence | unchanged citation, section rewritten |
| §0.29a | ZerosOfLFunctions 5.4–5.6 | yes (§5.4 entire logarithm, §5.5 Hadamard at order at most one, §5.6 corollaries) | yes: genus-one product and affine exponential for an entire function of order at most one | unchanged |
| §1.7b | ZerosOfLFunctions 6.3–6.4 | yes (§6.3 The exceptional zero, §6.4 The region for Hecke L-functions) | yes: region with at most one exceptional zero, existential constant | unchanged |
| §1.7b | ZerosOfLFunctions 8.2–8.8 | yes (§§8.2–8.8 present) | yes: §8.3 the truncated formula, used for `ζ` | unchanged |
| §2.42a | LFunctions §5.1 | yes | yes: the presented ray-class series on the plane, primitive series times the Euler correction | replaces "Layer 5" |
| §2.42a | LFunctions §§6.1, 6.2 | yes | yes: presentations of algebraic Hecke characters (type `A₀`, unitary part); finite order gives a ray class character | |
| §2.42a | LFunctions §§6.5, 6.6, 6.12 | yes | yes: `lFunctionC` continued from `Re s>1+σ`; completion `Λ(χ,s)=Λ_unit(χ,s−σ)`; primitive series times the factors at `𝔭∣𝔪₀, 𝔭∤𝔣₀` | |
| §2.42a | LFunctions §§7.1, 7.3 | yes | yes: nonvanishing on `Re s≥1` for nontrivial primitive ray class characters; order 0 of `ζ_K` at `1+it`, `t≠0` | the trivial character is covered by §7.3 |
| §2.42a | GlobalNumberFields Layer 9 | yes (Completed, "Layer 9: Hecke and ray class characters") | yes: ray class characters and their Hecke presentations | whole layer, as elsewhere in Layer 2 |

- Change since `a918dfc`: 58 lines. The Linnik repair, the two `[117]` citations and the `*Needs:*` line of §2.42a are this pull request's; the split §0.29c and the reordered close of §3.23e came with the merge of `main`, where the head and `main` agree.
- Source locators checked against the text: 1 (`bennettsiksek2020`, Theorem 5 and (26), lines 794–796); the sample target §0.18 is the only one in a changed passage. The corrected Bombieri locator of §0.6 stands as checked in the previous review.
- Cross-roadmap citations resolved: 9 (table above), plus the two consumers of §1.7b and AutomorphicLFunctionsAndLocalFactors, which cites §0.29 for centered growth and §§0.29a–0.29c for the paired theorem at this head.
- Record against the merge base: 4 layers, none removed or retitled; 0 headings removed, 5 added (§§1.4e, 1.6a, 1.7a, 1.7b, 2.42a); 0 Lean declarations removed, 1 added (`deuring_heilbronn_repulsion`).
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 165 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 64 warnings, all `declaration uses sorry` (one fewer than before: the removed declaration). The signature of `pairedHadamard_derivatives_positive` is unchanged; only its docstring now names §0.29c.
- Pull request text, read in full at this head: its sentences on this roadmap (the five sections gained, "loses or renumbers no section and gains no supplier", the one declaration received) agree with the head.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions and ExplicitNumberFields; no open pull request drops an id this roadmap cites and this pull request drops none of its ids; the open pull requests that conflict with this pull request do so in other folders, and the description gives the order for this one; Linnik's theorem now has one owner statement here (§1.10), which RieszSumsOverPrimesAndExceptionalZeros 1.7b restates as a corollary and cites.

Source independence: changed passages only; 3 passages (the opening of §1.7b, the locator sentences of §§0.6 and 0.18) compared with 2 sources, `bombieri1987` and `bennettsiksek2020`, none shared; contents not compared, since no layer is added, removed or reordered.

Research link: §§1.7a–1.7b and 1.10 are the Deuring–Heilbronn repulsion and Linnik's least-prime theorem (Linnik 1944; Knapowski 1962; Gallagher 1970; Bombieri, Astérisque 18, §6); §1.4e is the conductor-uniform character prime-number estimate (Iwaniec–Kowalski 2004, Theorem 5.27, as used by Bennett–Siksek 2020). Rests on the README and on `bombieri1987` and `bennettsiksek2020`.

## Not verifiable

- As in the previous review: Iwaniec–Kowalski [117] (Theorems 5.26 and 5.27 themselves; only Bennett–Siksek's reference to Theorem 5.27 was read), Davenport [112], Linnik [118], Knapowski [119], Gallagher [120], Bach [121] and Belabas–Diaz y Diaz–Friedman [122] (no text held); the printed page 374 of Bennett–Siksek (the text held is the preprint).

## Source issues

- none

## For the human reviewers

- Licence: Bach [121] and Belabas–Diaz y Diaz–Friedman [122] (Math. Comp., cited by §2.42a) and Jutila [R97] (Math. Scand., cited by §1.7) are cited by publisher locator with no text held; whether the publishers' pages are open archives is yours to settle.
- The two recorded decisions concern roadmaps under RiemannHypothesisForDirichletLFunctions; this folder removes nothing, so neither was needed here.
