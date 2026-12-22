# Review of ArithmeticTensorPrices (pull request #7654 at 031ad26)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 30 changed lines since `be383f1`. The head is the one the previous review read, so §9.4, its three Checks, its five supplier citations, the six added list lines, the locator, the fingerprint record and the description were each checked again; the mathematics of §9.4 is correct and nothing in the added text is wrong. One finding remains, on merge order alone: §9.4 rests on SpectralPointsOfPlacedTensors, which is still not on main. There are no small corrections and no format notes. Whether to wait for that roadmap or to move §9.4 is for a human to settle.

## R01 (P2) — Section 9.4 adds a dependency of a roadmap on main on a supplier that is not on main.

An implementer who takes §9.4 from main after this merge has no text for five of its prerequisites. In `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, the needs line of §9.4 (line 676) cites “SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1”, and the layer's Dependencies paragraph (line 698) repeats it. Those sections exist, and state what is used, at the head `ccb2323` of the open pull request that adds SpectralPointsOfPlacedTensors; the folder `TauCetiRoadmap/SpectralPointsOfPlacedTensors` is absent from main (`d6212b7`), from `Completed` and from this head. The dependency check reports the edge as upward. The older sections of this roadmap carry the same edge on main already, so this change does not create it; it extends it by a new section, and a roadmap on main may not name a supplier that main lacks.

No change to the mathematics is needed, and no rewording of §9.4 clears this. Either SpectralPointsOfPlacedTensors merges first, as the description's merge order already says, and this head is then rechecked against main; or §9.4 is stated in PlanarPricesInPositiveCharacteristic, its one consumer, with a sentence saying that it belongs in ArithmeticTensorPrices Layer 9, and this folder is left unchanged.

## Previous findings

- R01 — not repaired: the head is unchanged, line 676 still reads “*Needs:* 8.1–8.4, 9.3; SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1”, and the supplier is still absent from main. Written again as R01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 9.4 width function | S={a}; S={a,b}, a≠b; S=∅ | δ({a})=0 (zero function); δ({a,b})=H(E_ab(2))=d(a,b) by (ii); δ(∅)=0, no condition asked | width function | none |
| 9.4 scaling, X empty | K=ℚ, T=1, c=2 | F(2)=0; log₂1+F(1)=0; restriction alone gives only 1≠2, so the separate case is needed | holds | none |
| 9.4 scaling, X nonempty | T=I₂ at a≠b, d=1, c=5; T scalar padded to {a} | [5·I] at a sends T to 5T, [1/5·I] back; F=1 both; scalar: matrix [5] in dimension 1 | cT ≈ T | none |
| 9.4 monotonicity | U=0 ≤ T; T=0 | F(0)=−∞ ≤ F(T); restriction of 0 is 0 | holds | none |
| 9.4 block family ≈ direct sum | e₀⊗e₀, e₁⊗e₁ on {a,b}; a site of S with no leg | 0/1 maps e₀→e₀ (block 1), e₁→e₁ (block 2): I₂ → ⟨1⟩⊕⟨1⟩; no-leg site: at most one nonzero member | both restrictions exist | none |
| 9.4 direct-sum law | δ(S)=g>0: members E_ab(2), 0; all members zero; δ(S)=0 | 2^(g/g)+2^(−∞)=2, soft=g=F(sum); all zero: −∞=−∞; δ=0: max(0,0)=0 | law holds | none |
| 9.4 converse of 9.3(b) | F from H, then H_S of 9.3(b) | equals F=H on nonzero, 0 at zero; price systems vanish at zero tensors; d_δ=d | returns H | none |
| 9.4 Check 1 | two points, g>0, value 0 at zero | soft_g(g,0)=g·log₂3≈1.585g ≠ g; soft_g(g,−∞)=g | Check true and discriminating | none |
| 9.4 Check 2 | two points at distance 0 | only the zero system; e₀⊗e₀+e₁⊗e₁=E_ab(2); 0=max(0,0) | true | none |
| 9.4 Check 3 | cut price across {a} on {a,b,c} | δ(S)=g·log₂(flattening rank 2)=g; members of value g·log₂1=0; soft_g(0,0)=g | true | none |
| 9.4 locator | ACT Theorem A.1 (1), printed p. 6 (ACT lines 283–289) | item (1): scalar invariance, homogeneity, product additivity, restriction monotonicity, direct sums on S by soft_(W(S)); planar functional only | supports the special case as worded | none |
| Downstream sentence (line 908) | this roadmap's sections cited by PlanarPricesInPositiveCharacteristic | cited there: 5.1, 8.1–8.5, 9.2(b), 9.3(b)–(d), 9.4 | sentence true | none |
| R01 | supplier on main | 0 folders on main (`d6212b7`) or in Completed; 1 at the open head `ccb2323` | upward edge, extended by 9.4 | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.4 | SpectralPointsOfPlacedTensors §1.3 | yes, open head `ccb2323` | yes | first API bullet: products of placed tensors group to Kronecker products up to ≈ |
| 9.4 | SpectralPointsOfPlacedTensors §1.4 | yes, same head | yes | (c): an ordinary sum on a nonempty party type is a restriction of the direct sum |
| 9.4 | SpectralPointsOfPlacedTensors §4.1 | yes, same head | yes | monotone and ⊗-additive on nonzero tensors; H ≥ 0 on nonzero tensors; constant on ≈-classes |
| 9.4 | SpectralPointsOfPlacedTensors §4.2 | yes, same head | yes | δ>0: H=δ·log₂ of a spectral point, 0 at zero; δ=0: H vanishes on nonzero tensors |
| 9.4 | SpectralPointsOfPlacedTensors §5.1 | yes, same head | yes | conditions (i), (ii); zero function on single points; 0 when X has fewer than two points |

- Added list lines read: 6 (line 698; the sentence grown on line 908; “Also used in 9.4.” on lines 982–985). Each is true and names only what §9.4 needs or which roadmap uses it; none states, proves or instructs.
- Placement: §9.4 follows 9.3 at the end of Layer 9, before Examples and Dependencies, as a heading like 9.3; ids 9.1–9.3 and all 12 layers unchanged against the merge base. Layer 9 has no declarations in `Suggested.lean`, so none is owed for 9.4.
- Source locators checked against the text: 1 (ACT Theorem A.1 (1), page 6 read from the running head); the README already gives it in 8.5. No target of the seeded sample lies in the changed or affected passages.
- Cross-roadmap citations resolved: 5 supplier sections at the open head of SpectralPointsOfPlacedTensors; the consumer sentence against PlanarPricesInPositiveCharacteristic at this head.
- Elaboration: `Suggested.lean` (unchanged) elaborates with ten `sorry` warnings and no error.
- Fingerprints: 4 transitions, read as recorded; Layer 9 strengthened (a new section), 9.1–9.3 editorial (their text is identical to main; only the layer's Dependencies paragraph grew).
- Automatic checks: only the dependency check failed, and it is real (R01). The section check has 0 findings; nothing changes outside the folder beyond PlanarPricesInPositiveCharacteristic and the fingerprint record. `core = true` is present. The description agrees with this head.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors and PlanarPricesInPositiveCharacteristic for the changed passages; price systems are owned by SpectralPointsOfPlacedTensors §5.1, local prices by ArithmeticTensorPrices §8.4, their conversion by §9.4; nothing else shared. The four other open pull requests that change this folder merge cleanly with this one, and the description gives their order.

Dependency check output:

    UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#520) at README lines [293, 324, 332, 345, 366, 374]
    depcheck: 81 roadmaps, 300 edges, 1 problem(s)

Section check output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323)
    sections: 0 finding(s) against be383f16f886 (CYCLE, UNRESOLVED and HELD block)

Source independence: changed passages only: 5 passages (the statement of 9.4, its locator sentence, steps 2 and 4 of its route, its first Check) compared with 1 source, ACT Section A1 and Theorem A.1; none shared. The change adds 1 locator, to ACT. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The README develops the tensor prices and arithmetic comparison questions of OpenAI's ATG and ACT (2026). Section 9.4 supplies the general price-system version of ACT Theorem A.1 (1)'s direct-sum law, used by PlanarPricesInPositiveCharacteristic. This rests on the README, the consumer and ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance. Here it does so for ATG, ACT and OAI26lib (OpenAI mathematics collection, unrefereed, read in the cache). The added 9.4 generalises ACT Theorem A.1 (1) and is used by PlanarPricesInPositiveCharacteristic. Field: number theory and tensor rank. The author matches no cited author.

## Filed text

Filed text: none found.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 remain settled as uncertified; no changed passage depends on them.

## Source issues

- none

## For the human reviewers

- SpectralPointsOfPlacedTensors (#6836) is still open. R01 is the only finding, for the second review at this unchanged head; no edit of §9.4 clears it. Decide: merge #6836 first, or move §9.4 to PlanarPricesInPositiveCharacteristic.
