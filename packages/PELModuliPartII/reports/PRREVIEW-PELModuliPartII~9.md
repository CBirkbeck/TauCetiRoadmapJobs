# Review of PELModuliPartII (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `c50442c`. I checked the new sentence of §0.1, which makes the relative dual a duality in the sense of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43, against Mihatsch's dual window (Mih19 §11.1) and against that section at this head. I checked the restriction of §7.10's comparison to places ν of residue characteristic prime to the CM ideal a against §7.2, LZ22 §§11.2 and 14.1, HLSY23 §10.2 and RSZ21 §§4.1 and 6. Both changes are correct and nothing blocks. There are two small corrections: §7.10 still has a Check and a route sentence that read as covering the places above primes dividing a, and the three inherited supplier gaps are listed once. There are two format notes, a LaTeX brace in the new sentence and a supplier contract that does not name §R07.1.43. Nothing is left for the human reviewers.

## C01 — §7.10 now compares localizations with §7.2 only for ν prime to a, but its first Check and the end of its route still read as covering every ν

A reader takes the Check "At a self-dual unramified inert place localization is the smooth Layer 7 model" (line 1404) to hold at every such place. At a ν above a prime dividing a, though, that model is not defined: §7.2 takes a prime to p (its API, line 1255). The changed API bullet (line 1398) no longer identifies the localization there. LZ22 §14.1 (p. 85) allows a to be divisible by primes split in F. When F⁺ ≠ ℚ, a prime p can have a split place dividing a and also an inert place with self-dual lattice, and that inert place is exactly the case the Check describes. The route's last sentence has the same problem: it proves "finite flatness and the stated regular loci" from the semi-global models, which it now provides only for ν prime to a.

The smallest repair is to restrict the Check to ν prime to a and to say in the route what holds above primes dividing a. Any of the following would do:
- those places are outside the comparison;
- a is chosen prime to the residue characteristics where regularity is asserted, which RSZ21 Remark 3.7(iii) (p. 12) permits;
- there the localization is the semi-global model of RSZ21 §4.1, which fixes a with no coprimality condition and states the kernel condition through lattices in W.

## C02 — Three supplier gaps the roadmap already had on `main` remain: gap:zink-display-equivalence, gap:unitary-multichain-stabilizer and gap:bad-prime-projectivity

They are not new and they do not block. One of them sits in the *Needs:* line of the changed §0.1 (line 197). The repair is the usual one. State each gap as a new section at the end of the supplier layer it names (PELModuli Layer M2 after §M2.15, ReductiveGroupsPartII after §RG2.3.5, ShimuraCompactifications Layer 7), cite those sections, and drop the contracts under `## Exact supplier contracts`. ShimuraCompactifications is already revised by this pull request.

## N01 — The new sentence of §0.1 writes `κ_{X^∨}` with a TeX brace outside a code span (line 167)

Writing it in a code span (`(κ_X)^∨∘κ_{X^∨}=id`) or as κ_(X^∨) would render it.

## N02 — The From FiniteFlatGroupsAndIntegralPadicHodgeTheory contract still describes Layer R07.1 only as "finite flat group schemes and p-divisible groups"

§0.1 now also takes from that layer the quasi-polarizations, multipliers, Rosati involutions and adjoints of §R07.1.43. Naming §R07.1.43 in the contract (line 1987) would help the reader.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1: biduality κ is evaluation and (κ_X)^∨∘κ_{X^∨}=id | rank-1 window P=S·e | κ_{P^∨}(e*)=e***; (κ_P)^∨(e***)=e***∘κ_P sends e to 1, so the composite gives e* | identity holds; Mih19 p. 41 also identifies P^∨∨ with P | none |
| §0.1: sign convention λ^∨=−λ under evaluation biduality | rank 2, alternating form (e₁,e₂)=1 | λ(e₁)=e₂*, λ(e₂)=−e₁*; λ^∨κ(e₁)=−e₂*=−λ(e₁) | alternating ⇔ λ^∨=−λ, matching Mih19 Def. 11.6 | none |
| §0.1: wrong model, biduality −ev | same form | λ^∨κ′(e₁)=+e₂*, so alternating forms would satisfy λ^∨=+λ | excluded: the sentence fixes evaluation | none |
| §0.1: dual is O-linear on Hom | a∈O acting on P through O→W_O(R) | (a·f)^∨=f^∨∘(a·id)^∨=a·f^∨; so ι(a)^†=λ⁻¹ι(a)λ=ι(a) for O-linear λ | holds | none |
| §0.1: biformal class stable under dual and base change | X biformal; relative height 1, dimension 1 | P^∨∨=P nilpotent, so X^∨ is biformal; height 1, dim 1 has étale dual, outside the class (§0.1 Check) | holds | none |
| §0.1: polarizations = quasi-polarizations that are isogenies | O′-display of the Lubin–Tate Check, (e₁,e₂)=1 | isomorphism with λ^∨=−λ: principal in Mih19 Def. 11.9 and in §R07.1.43 | agree | none |
| §0.1: multipliers used in §0.2 (O_K^×-multiples) | K=ℚ_p(√p), c=1+√p | c∉ℚ_p^×; §R07.1.43 at head adds locally constant K^×-valued c acting by ι(c) | covered | none |
| §0.1: Rosati and adjoints of §§0.3–0.4 | §0.3: λi(a)=i(ā)^∨λ | ⇔ i(a)^†=i(ā), the O-compatibility bullet of §R07.1.43; §0.4 C(f^†)=C(f)^† uses the same adjoint | agree | none |
| §7.10 route and API: localization at ν prime to a is §7.2's model | a=O_{F⁺} (HLSY23 (H1)); a divisible by a split v₁ over p (LZ22 §14.1) | a=(1): every ν covered; v₁∣a: §7.2 and LZ22 (M6) need a prime to p, so ν over p excluded | restriction equals §7.2's domain | none |
| §7.10 Check at self-dual unramified inert places | inert v₂ and split v₁∣a over the same p, F⁺≠ℚ | at ν over v₂, a is not prime to p: §7.2 undefined, API bullet silent | reads too widely | C01 |
| §7.10 *Needs:* gains §7.2 and §6.7 | order inside the roadmap | §6.7 before §7.2 before §7.10; §7.2 already needs §6.7 | no cycle | none |
| Sampled target §7.10, locators | LZ22 §§14.1–14.2; HLSY23 §10.2; RSZ21 Thms 6.2, 6.7 | printed pp. 84–85, 77–79, 30, 32; (G0)–(G5) match the lattice conditions and Drinfeld levels stated | correct | none |
| Headline theorems (Suggested.lean, unchanged) | docstring's five groups | none statable; the carriers it names are as stated at the pins | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43 (through Layer R07.1) | yes, at this head (added by this pull request) | yes: its definitions for every duality with the listed properties, and K^×-valued multipliers for this O-linear dual | new citation; N02 |
| §0.1 | PELModuli §M2.15 | yes, main | yes: displays in characteristic p and polarized O-displays, which §0.1 distinguishes from its own | |
| §0.1 | gap:zink-display-equivalence | — | — | inherited gap, C02 |
| §0.1 | HilbertModularVarietiesAndShimuraCurves §R18.5.4 | yes, main | yes: strict O_K-action and relative height with rank X[π]=q^h | |
| §0.1 | EndoscopicTransferAndUnitaryTraceComparison §7.6 | yes, main | yes, for quasi-isogenies as isocrystal maps over 𝔽̄_p in the ℤ_p case | untouched entry |
| §0.1 | VectorBundlesAndIsocrystals Layer 0, "Ramified coefficient rings and coefficient changes" | yes, main | yes: W_O(A) for every O-algebra, ghost polynomials as in §0.1 | |
| §0.1 | VectorBundlesAndIsocrystals Layer 1, three named units | yes, main | yes: W_O(k)≅O_K̆, finite isocrystals, Dieudonné–Manin slopes | |
| §7.10 | PELModuli §§M4.5–M4.6 | yes, main | yes for normalization in a finite étale generic cover (stated for the good PEL model; the finiteness, normality and flatness arguments are general) | untouched entry |
| §7.10 | SchemeAndStackFoundations Layer 1 | yes, main | yes: descent, algebraic spaces and stacks | |
| §7.10 | IgusaVarietiesAndTorsionConcentration §0.31 | yes, main | yes: Drinfeld-level models, signature (1,n−1), split v₀ with matching, regular after unramified reflex extension | |
| §7.10 | EndoscopicTransferAndUnitaryTraceComparison §10.2 | yes, main | yes: Drinfeld-level deformation rings and regular finite covers | |

- Source locators checked against the text: 11. They are LZ22 §11.2 (M6), p. 75, and §§14.1–14.2, pp. 84–85; HLSY23 §10.2, pp. 77–79; RSZ21 Remark 3.7, p. 12, §4.1, Theorems 6.2 and 6.7 and Remark 6.3, pp. 30–32; and Mih19 Definition 11.1 with the remark after it, Lemma 11.4 and Definitions 11.6 and 11.9, pp. 41–43.
- Library declarations opened at the pins: Tau Ceti `AbelianVariety` (AlgebraicGeometry/AbelianVariety/Basic.lean) and `TauCeti.FormalScheme.Spf` (AlgebraicGeometry/FormalScheme/Spf/Basic.lean), and Mathlib `WittVector.Isocrystal` (RingTheory/WittVector/Isocrystal.lean). Neither pin has quasi-polarizations, strict O-modules or O-displays, so the change duplicates nothing.
- Cross-roadmap citations resolved: 11 (table above). Consumers of §7.10: only GrossZagierAndArithmeticHeightsPartII §§10.1, 12.1 and 12.5, at this head, which use the localization only for ν prime to a.
- Record kept: no layer, item, heading or Lean declaration is removed or renumbered. The README at `c50442c` and at the head have the same 10 layers.
- Overlap check: read GrossZagierAndArithmeticHeightsPartII (main and the open revision), IgusaVarietiesAndTorsionConcentration and ShimuraVarietiesPartII. Nothing is shared: GrossZagierAndArithmeticHeightsPartII consumes §§7.2 and 7.10; IgusaVarietiesAndTorsionConcentration supplies §0.31; ShimuraVarietiesPartII's Rosati similitude groups are not this roadmap's objects. The other open pull request changing this folder merges cleanly with this one.
- Dependency check: `depcheck: 26 roadmaps, 121 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, no messages. The file is unchanged and states nothing, as its docstring says.
- Automatic checks: TeX syntax on line 167 (N01) and files outside the folder (set aside below); everything else passes. The three inherited gaps are C02.
- Downstream use: not run (review of a change). The changed API of §7.10 has one consumer, which is consistent with it (above).

Source independence: changed passages only; 3 passages compared with 4 sources (Mih19, LZ22, RSZ21, HLSY23). None shares more than three consecutive words, all of them standard terms. The largest share of the README's citations is LL22, about 43 of 296 citations of source keys. Contents were not compared, since no layer was added, removed or reordered.

Research link: Layers 6–7 build the Rapoport–Smithling–Zhang integral models whose localizations Li–Zhang (LZ22, Kudla–Rapoport conjecture, §14) and He–Li–Shi–Yang (HLSY23, Krämer models, §10.2) use. The relative duality of §0.1 underlies Mihatsch's relative comparison for the arithmetic fundamental lemma (Mih19, Part III). This rests on the README summary and on the sources read.

## Not verifiable

- None in the changed passages. ACZ16, settled as uncertified, is cited only by untouched text of §0.1.

Automatic checks set aside as false positives: the check on files changed outside the roadmap folder listed the 27 files of the other roadmap folders this pull request revises. Each of those folders has its own review, and a diff excluding them shows nothing else.

## Source issues

- **Gap** in LZ22 at §14.1, p. 85: the source says the base change of the global model to every O_(E,(ν)) is a semi-global model of §11, although (M6), p. 75, defines those only for a prime to p and §14.1 lets split primes divide a; it should restrict to ν prime to a or define the semi-global models for such a; affects a stated result.

## For the human reviewers

- none
