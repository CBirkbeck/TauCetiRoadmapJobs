# Review of HeckeIdealsAndTaylorWilesRelations (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HeckeIdealsAndTaylorWilesRelations/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines changed since `e47c8ec`: the origin labels of 3.13a and 4.2a, the [WWE17] reference entry, and the citation of NoncommutativeAndEquivariantIwasawa, now by §F.6.3. Each change is correct against Thorne (2022), Wake–Wang-Erickson (2017) and the supplier's section, and three of the four earlier small corrections are repaired. There is no finding; accepted with one small correction (carried, on untouched text of 9.9 (a)) and one format note, neither blocking. For the human reviewers: the method labels were not compared with the formal proof.

## C01 — Untouched text: README 9.9 (a) is narrower than the theorem the README cites for it

9.9 (a) (lines 524–529) asks for `n ∈ {2, 3}` and irreducibility on every open subgroup of `G_F`. Thorne's Theorem 6.1 (Tho22 lines 1169–1172 of arXiv v1) gives `H¹_f(F⁺, ad r) = 0` for every `n ≥ 2` when the restriction to `G_{F(ζ_{p^∞})}` is irreducible, which the hypothesis of (a) implies; line 539 says so ("without the bound on the rank"), but no roadmap on `main` or at an open head states the general theorem. A separate pull request would state it, as a clause of 9.9 or beside Newton–Thorne in ModularityAndLanglandsExtensions §4.1, and read (a)–(c) off it.

## N01 — Origin lines cite by author and year where the README has reference keys; one line of the route of 3.13a is no longer wrapped

"Geraghty (2019)", "Chenevier (2014)", "Wake and Wang-Erickson (2017)", "Thorne (2022)" (lines 62–63, 320, 512) would be [Ger19], [Che14], [WWE17], [Tho22]; the Geraghty attribution has no locator and the [WWE17] entry no given names. Line 223, rewritten for §F.6.3, runs to about 250 characters where its neighbours are wrapped at 135.

## Questions for the author

- Is the journal reference of [Tho22] (Pure and Applied Mathematics Quarterly 18 (2022), 2159–2202) right, and does its numbering agree with arXiv v1? I read arXiv v1 only, which carries no journal reference.
- Which statement of Geraghty (2019) is 3.13a adapted from? The paper is paywalled and the label gives no locator.

## Previous findings

- none: the previous review, of `e47c8ec`, had no finding (no R01). Its small corrections and format note are accounted for here:
- C01 of that review (4.2a's origin label) — repaired: "adapted from Thorne (2022), §3 (Lemma 3.7, Proposition 3.8) and §5 (its Taylor–Wiles data and relation (5.1)) … here the full flag at Iwahori level".
- C02 of that review (Wake–Wang-Erickson's hypothesis) — repaired: "equal, when the eigenspace `X_θ` of an Iwasawa class group vanishes, to the Eisenstein component … (Theorem 4.2.8)", in the label and in the [WWE17] entry.
- C03 of that review (the description's exceptions) — repaired: the description now names "HeckeIdealsAndTaylorWilesRelations 10.1, which keeps its statement for every lattice and every `Σ ⊂ S`".
- C04 of that review (9.9 (a) narrower than Thorne's theorem) — not repaired: untouched text; C01 above.
- N01 of that review (author–year citations) — not repaired: N01 above.

## Verified sound

| Statement | Instances tried | This roadmap's side | Other side (source, supplier, library) | Result | Change |
|---|---|---|---|---|---|
| 4.2a origin label (changed) | `n = 2`, blocks `1 + 1`; modules with `(Nv − 1)π = 0` and without | resultant `x₁ − x₂`; here the composite `U₂ − Nw·U₁`, one of the 4 factors of `f` (line 368: 2 ordered pairs × 2 kinds) | Tho22 Prop. 3.8 (line 632): `fg = gf = Res` when `(q_v − 1)π = 0`; datum (lines 920–927): coprime factors, no residual condition; (5.1) (line 945): `Res_{v,q}^{n!}` | label true clause by clause; the multiplier in (5.1) is the `q`-resultant (line 247), covered by "a resultant" | none |
| 4.2a origin against its method label | `n = 3` | 3 factors `U_{i′} − Nw·U_i`, `i < i′` (line 332), among the 6 norm-carrying factors of `f` | `f` of line 368 has 12 factors per `j` | composite divides `f` | none |
| 3.13a origin label and [WWE17] entry (changed) | `X_θ = 0`; `X_θ ≠ 0` | equality stated only when `X_θ` vanishes | WWE17 Thm 4.2.8 (line 509): assumes `X_θ = 0`, `R^ord → H` an isomorphism; `X = lim Cl(ℚ(ζ_{Np^r})){p}` (line 106), `θ`-eigenspace (line 99) | agree | none |
| 3.13a route (c), §F.6.3 (changed) | de Rham, Frobenius semisimple, `N = 0` | de Rham ⇒ potentially semistable ⇒ with `N = 0` potentially crystalline, then flag by §3.6 | NoncommutativeAndEquivariantIwasawa §F.6.3: de Rham iff potentially semistable over every `p`-adic field, any weights, `p = 2` included | covers the use | none |
| Headlines in `Suggested.lean` | file unchanged | no declaration; docstring names 3.13a, 4.2a, 9.9, 10.1 (b) as not statable | elaboration: no output | consistent | none |

The rows for the untouched statements (9.9, 10.1 and its Checks, the §16.1 contract, the method labels) stand as in the previous review, of `e47c8ec`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.13a (route (c), Needs line 271; Dependencies line 311; contract line 939) | NoncommutativeAndEquivariantIwasawa §F.6.3 | yes, on `main` and at the head (README line 3988) | yes: Berger's theorem, de Rham iff potentially semistable | §F.6 before; §F.6.3 is the subsection that states it |
| 3.13a (route (c), line 223, rewrapped) | PadicHodgeTheory §3.6 | yes (line 681) | yes: labelled ordinary flags and characters | unchanged citation |
| 3.13a (route (c), line 223, rewrapped) | PotentialAutomorphyInfrastructurePartII §§0.4, 3.13 | yes (lines 142, 712) | yes: ordinary Galois representations; the `Λ`-adic representation | unchanged citations |
| 3.13a (Needs, line 267) | PotentialAutomorphyInfrastructurePartII §§0.5, 3.5–3.14 | yes (lines 156, 536–735) | yes: ordinary implies `ι`-ordinary; descent to `G`; `r_l(π)` with (i) and (v); `U`-operators, big ordinary Hecke algebra, freeness over `Λ`, classicality, the `Λ`-adic representation, eigensystems to `GL_n` | unchanged citation |
| 3.13a (Needs, line 268) | IntegralHeckeAndGaloisDeterminants Layers 0–1, §4.1 | yes (lines 156, 1396, 2754) | yes: determinants and Cayley–Hamilton quotients; gluing over a compact ring from jointly injective coefficient maps (line 2779) | unchanged citation |
| 3.13a (Needs, line 268) | LocalGaloisDeformationRings §§1.3, F.2.1, F.2.2, F.2.11 | yes (lines 1336, 549, 591, 909) | yes: the character rings `Λ_v`, `Λ̃_v`; the condition `Φ_p`, which `G_{F,S}` and local groups satisfy; continuous pseudodeformation rings | unchanged citation |
| 3.13a (Needs, line 269) | EndoscopicTransferAndUnitaryTraceComparison §6.29 | yes (line 2579) | yes: weak base change to an isobaric sum of discrete blocks, `[F:ℚ] ≥ 2`, compact at infinity | unchanged citation |
| 3.13a (Needs, line 269) | AutomorphicGaloisRepresentationsPartII §§AG2.3, AG2.5, AG2.6 | yes (lines 1365, 1833, 2164; the named theorem at line 2442) | yes: existence at arbitrary regularity; comparison away from `ℓ` with monodromy; full polarized compatibility at `ℓ` under `ExtremelyRegularIrreducibility n` | unchanged citation |
| 3.13a (Needs, line 270) | BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 | yes, at this head (line 1253) | yes: Galois representations of definite unitary groups, standard form, CM extension unramified at finite places, `[E⁺:ℚ] ≥ 2` | a sub-roadmap of this family, the pull request's own |
| 3.13a (Needs, line 270) | ModularityAndLanglandsExtensions §2.43 | yes (line 1110) | yes: proves `ExtremelyRegularIrreducibility n` for every `n ≥ 2`, the premise of the §AG2.6 comparison | unchanged citation |
| 3.13a (Needs, line 270) | PadicHodgeTheory §§3.5, 3.6 | yes (lines 659, 681) | yes: crystalline and semistable classification; labelled ordinary flags and characters | unchanged citation |
| 3.13a (Needs, line 271) | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes (line 1455) | yes: unitary-normalized Satake roots of absolute value strictly between `q^(−1/2)` and `q^(1/2)`, for unitary generic unramified representations | unchanged citation |
| 4.2a (Needs, line 480) | PotentialAutomorphyInfrastructurePartII §§3.4, 3.6, 4.1, 4.2 | yes (lines 522, 556, 763, 787) | yes: exactness and freeness over `O[U/V]`; `r_l(π)` with compatibility at split places; Taylor–Wiles data and level structures | unchanged citation |
| 4.2a (Needs, line 481) | SmoothRepresentationsOfLocalGroups §§SR.2.2, SR.2.3, SR.3a.1 | yes (lines 1646, 1806, 1939; the named items at lines 1717, 1794, 1852, 2011) | yes: exactness of the Jacquet functor, Jacquet modules of principal series, Iwahori invariants, the subrepresentation theorem | unchanged citation |
| 4.2a (Needs, line 481) | EndoscopicTransferAndUnitaryTraceComparison §§10.18, 10.20, 10.30 | yes (lines 3847, 3888, 4127) | yes: the semisimple Weil parameter, additive on supercuspidal support; rank-one geometric reciprocity; identification with the classical correspondence | unchanged citation |
| 4.2a (Needs, line 482) | IntegralHeckeAndGaloisDeterminants §1.3 | yes (line 1742) | yes: henselian lifting and generalized matrix algebras (line 1793) | unchanged citation |
| 4.2a (Needs, line 482) | Chebotarev Layer 10 | yes, completed roadmap (line 410) | yes: Chebotarev in Dirichlet density | unchanged citation |

- Source locators checked against the text: 6 (Tho22 Lemma 3.7, Proposition 3.8, the Taylor–Wiles datum of §5, relation (5.1), the `q`-resultant of §2; WWE17 Theorem 4.2.8 with §2.1).
- Cross-roadmap citations of the changed sections resolved: 17 rows (table above), all present.
- Record kept: no layer, item or heading removed, renumbered or retitled; against the merge base the folder has 88 insertions and 4 deletions, in labels and citations.
- Dependency check: `depcheck: 37 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. No file changed outside the folders the pull request declares.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output. The file declares nothing, so there was no `#check` comparison and no one-tactic probe to run.
- Description: its sentence on 10.1 agrees with the head; the change of this round (labels, a reference entry, a subsection number) needs no sentence there.
- Sample: 3.13a and 4.2a fall in the changed passages and were checked as above; 9.9 and 10.1 are untouched.

Overlap check: read UniformWildKernelBounds, BaseChangeAndGaloisRepresentationsForUnitaryGroups, PotentialAutomorphyInfrastructurePartII, ReducibilityIdealsAndUltrafilterPatching; the change adds no object, and the owners stand as in the previous review (big ordinary Hecke algebras and Taylor–Wiles data: PotentialAutomorphyInfrastructurePartII Layers 3–4, the reducible-determinant variants here; `Ш` kernels at `Σ = S`: ArithmeticGaloisDuality §D7.6a). Another open pull request conflicts with this one in ten other roadmaps' READMEs, none of them this folder; the second to merge renumbers the supplier additions the two share.

Source independence: 3 passages compared with 2 sources (Tho22, WWE17), changed passages only; longest shared run 6 words, a standard name from the WWE17 abstract (WWE17 lines 10–11); largest share [FormalProof], about 67 of 77 locators, a Lean repository not compared; contents not compared, since no layer is added, removed or reordered.

Research link: 9.9 is a case of Thorne (2022), Theorem 6.1, and uses Newton–Thorne (2023); Layers 3–4 adapt Geraghty (2019), Wake–Wang-Erickson (2017) and Thorne (2022) §§3, 5 to a reducible residual determinant; 10.1 extends Poitou–Tate duality (Milne, I §4). Rests on the README's sources and on Tho22 and WWE17 as read.

## Not verifiable

- Geraghty (2019), Mathematische Annalen: paywalled, no open copy; 3.13a's label gives no locator.
- The journal details of [Tho22]: arXiv v1 carries none.
- The method labels of 3.13a, 4.2a, 9.9 and 10.1 against [FormalProof]: the repository was not read.

## Source issues

- none

## For the human reviewers

- Decisions: neither concerns this folder; nothing leaves it. 10.1 stays and cites ArithmeticGaloisDuality §D7.6a for `Σ = S`.
- Not tested: [FormalProof], a Lean repository, carries about 67 of the README's 77 locators; the four method labels were not compared with it.
- Labels: 4.2a's origin label now credits Thorne (2022) §§3 and 5; the origin labels of the family's other roadmaps were not sampled here.
- 10.1 keeps, beside its Corollary-of line, a route for (a)–(c) close to the proof sketch of ArithmeticGaloisDuality §D7.6a; the family's convention on second routes allows it.
