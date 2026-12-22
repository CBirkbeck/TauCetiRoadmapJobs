<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42076#issuecomment-7934024310 -->
Red team round 1 pass b (claude) of 4ca850b

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (the docstrings of D/Disk.lean, D/PatchSpec.lean, D/PatchLocal.lean, D/Soup.lean and D/SeparatorGraded.lean against 2.1, 3.1, 3.2 and 4.1, and OAI26 §16 against Scope and ownership), none shared beyond forced formulas; largest share OAI26lib, 27 of 29 locators; contents: OAI26lib is a folder of modules with no table of contents, and the layer order is the one the Needs lines force (readings → maps → values → named statements → assembly), so independent.

**Research link:** by the README's Summary only, this roadmap serves the Tate conjecture for surfaces over finite fields and BSD for abelian varieties over function fields, through DivisorClassesOnSurfacesOverFiniteFields and PlanarPricesInPositiveCharacteristic. The headline is the diagonal step of the OpenAI collection's tensor-price argument (OAI26lib, 2026). The README names no refereed source for the link.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"). Its headlines (patch rule, diagonal, soups, hosts, sockets) are carried by openai/math lean/OAI, verified in D/ and FF/NoPatch.lean, which meets the tests of published mathematics, personal mathematics and importance. Field: combinatorics and circuit complexity, which is mathematics. No author name matches CBirkbeck.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and one format note, none blocking. Every Check and worked example was recomputed. Every declaration of `Suggested.lean` was compared with the README, with the supplier text of ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §§2.1–2.5 at their open heads, and with the cited modules of OAI26lib at commit 25d68c0. None is false, and none is stated at a generality other than the README's.

## C01 — The uniqueness half of the socket theorem holds by extensionality and injectivity, so as a target of `Suggested.lean` it asks an implementer for nothing

If G and H both realise the records, then for every dart d the socket at G's partner of d and the socket at H's partner of d are both the reverse of the socket at d. Injectivity of d ↦ socket at d then gives equal partners, and the structure `PortMap` has only the field `partner` besides a proof. So `PortMap.Realises.unique` (`Suggested.lean`, the declaration after `balanced_iff_exists_realises`) is a two-line proof: `ext` followed by `hinj ((hG d).trans (hH d).symm)`. By the padding probe it would leave `Suggested.lean`; the README keeps 3.3(a)(ii) as a target. The pin form `Host.value_eq_one_add_of_pinCount` comes close: it regroups a finite sum by the exponent, and the library proves it in about twenty lines (OAI26lib, D/Soup.lean, `Soup.val_by_pin` and `Host.val_eq_one_add`). The authors could likewise treat it as a README target rather than an acceptance test; that is their choice.

## C02 — In 4.1, the grade vocabulary of (GA) is credited to PlanarPricesInPositiveCharacteristic §2.2(f), which does not use it

The (GA) bullet of 4.1 says "In its words, at grade n a presentation is *recognised* …, a function is *accessible* …, a predicate is a *query* …". The nearest antecedent is PlanarPricesInPositiveCharacteristic §2.2(f), but that roadmap (at its open head) uses none of "recognised", "accessible" or "query". Its (f) speaks only of amounts and of fast presentations and derivable bits. The three words are the library's: OAI26lib, D/SeparatorGraded.lean, the structures `Recognize`, `Access` and `Query`. A reader who looks for them in the supplier finds nothing. Repair: "In the words of OAI26lib (D/SeparatorGraded.lean), …", or "Write: at grade n …".

## C03 — Scope and ownership says both that this roadmap owns the failure of the patch rule in every reading and that PlanarPricesInPositiveCharacteristic §2.5's failure modulo m is not restated here

The ownership list ends with "the diagonal, the conditional failure and the failure of the patch rule in every reading (Layer 5)". The list of statements owned elsewhere includes "§2.5: the failure of the patch rule modulo every m ≥ 2", under the heading "Stated by other roadmaps and not restated here". Yet 5.2, and `not_patchRule` at φ = `modulo m hm`, do restate that statement. 5.2 itself says correctly that modulo m "this is PlanarPricesInPositiveCharacteristic §2.5, through the instance of 3.2". The filed text frames it the same way (its §12(b)). So the mathematics is cited correctly, and only the ownership sentence contradicts it. Repair: in the ownership bullet, say that this roadmap owns the diagonal, the conditional failure, the failure in the dyadic reading, and the statement for a reading as a parameter, whose instance modulo m is PlanarPricesInPositiveCharacteristic §2.5.

## N01 — The guide to the layers in the Summary says "Layer 3 values in a reading, with sockets and decks", but Layer 3 also holds kits, slabs, compression and looms (3.4, 3.5); would add them, or say "and the formats built on them"

## Verified sound

**Suggested.lean, declaration by declaration** (64 declarations read; 5 `sorry`'d theorems; no sorry'd data, no `set_option`, no `lemma`; each elaborated type was compared with its README statement). Each restated object was opened in OAI26lib at 25d68c0 and compared clause by clause:

| declaration (section) | context | compared with | values / instances | result |
|---|---|---|---|---|
| `Reading`, `weight`, `modulus`, `Expands` (1.1) | none | D/Flavor.lean `Flavor`, `cash`, `modulus`, `Expands` | ω(0)=1 both; ω(−1)=1/2 dyadic, 0 mod 2; 3 = 2·1+1·1 dyadic; 3 ≡ 1 mod 2 with exponent 0; empty family: x=0 (dyadic) / m∣x (mod m) | same bodies |
| `Reading.Near` (1.2) | none | D/Near.lean `Near` | mod 3, u−u′=2.6: z=1 gives 0.4, z=0 gives 2.6, z=2 gives 3.4, so 0.4-near and not 0.3-near; mod 4, |2−4z| ≥ 2 | true |
| `Scale` and `B`, `L`, `N`, `n`, `D`, `Processor`, `Input`, `neighbour`, `Cables`, `IsWiring` (1.3, 3.1) | `variable (s)` | D/Scale.lean; D/Soup.lean `neighbor`, `Paired` | T = 2^(2u), u = 2·10^5000: T^f = 2^(4·10^10000) < 2^T; T = f+1: T^f ≥ 2^(16609 f) > 2^(f+1) | same |
| `inputBits`, `argumentBits` | `variable (s)` | D/Host.lean `invocCodec` (word, bool, `Codec.fin`, pi of words); D/DSL.lean `Codec.fin` has `Nat.clog 2 m` digits | D+1 = N²+1 needs clog = 2L+1 digits | same |
| `Derivable`, `IntDerivable` (1.4) | `{X}` | D/DSL.lean `Makes` (inductive: stop / step of ≤ max 4 w arguments), `Digits` | list of ≤ k gates versus k-bounded inductive: equivalent; −1 has every `testBit` true, so it is derivable at cost 0 | equivalent |
| `Presentation`, `bitSet`, `Fast`, `Easy`, `Emits` (1.4) | `{X}`, `{Y}` | `Codec`, `Codec.src`, `Codec.Fast`, `Codec.Easy`; D/SoupFast.lean `Emits` | {0,…,4}: 3 digits; image indicator ¬(b₂∧(b₁∨b₀)) excludes 5, 6, 7 | same |
| `PortMap`, `Connected`, `IsFlow`, `wedge`, `area`, `totalArea`, `IsDisk` (2.1) | `{V}` | D/Map.lean `Preconn`; D/Disk.lean `Flow`, `area` (area l + wedge p l.sum, equal to ours by bilinearity), `Disk` | square: 1+0−1+1+0+1 = 2; order 0,2,1,3: 0+1−1−1+1+0 = 0; reversed: −1+0+1−1+0−1 = −2 | same |
| `Soup` and its members (3.1) | `{s}` | D/Soup.lean `Soup` (with `[Nonempty Coord]`), `Valid`, `val`, `pinCounts`, `sparsity`, `SmallA`, `SmallB`; D/SoupFast.lean `FastData` | dropping `Nonempty Coord`: padding with one coordinate (threshold 0, no charge, empty-word presentation, no slots) keeps validity, value, sparsity (charge 0 there), smallness and fastness, so PA, PB and HD are the library's | equivalent |
| `Host`, `pinCount`, `value`, `Fast` (3.1) | `{s}` | D/Soup.lean `Host.pinCounts`, `Host.val`; D/Host.lean `Host.Fast` | pins (0,1): 1/2 dyadic, 0 mod 2 | same |
| `Host.value_eq_one_add_of_pinCount` (3.1(a)) | `{s} (F)` | D/Soup.lean `Host.val_eq_one_add` | valid μ has e(μ) ∈ [−D,0], one pin each; ω(0)=1 in both readings | true (C01) |
| `LocalRule`, `Small`, `partitionFunction`, `Piece`, `Piece.value`, `PatchRule` (3.2) | none | D/PatchLocal.lean `LocalRule`, `Small` (\|wt\| ≤ 1), `partition`; D/PatchSpec.lean `Piece`, `Bounds`, `CanExpand`, `PatchRule` | one vertex, weight −1, s = 0: Z = −1, Σ2^e ≥ 0, so s > 0 is needed dyadically; mod m: r = m−1 copies of the empty piece; window (−L+M)w < 0 < Hw for w ≥ 1 | same quantifiers and bounds |
| `sockets`, `Balanced`, `PortMap.Realises` (3.3) | `{R κ V}` | D/GrammarSocket.lean `sockets`, `Bal`, `Map.Match` | (0,0)×3, (1,1): 4 realising involutions; (a,b),(b,a),(c,c),(d,d): 1 | same |
| `balanced_iff_exists_realises` (3.3(a)(i)) | `[Fintype V]` | `Multiset.tab_involutive`, `bal_tab` | ⇐ partner is a bijection carrying κ-darts to swap κ-darts; ⇒ match by rank in each fibre; V empty: both sides true | true |
| `PortMap.Realises.unique` (3.3(a)(ii)) | `{R κ V}` | `Map.Match.unique` | ext + injectivity | true (C01) |
| `PhaseA`, `PhaseB`, `HostDiagonal` (4.2) | none | D/Final.lean `PhaseA`; D/SoupFast.lean `PhaseB`; D/Host.lean `HostDiagonal` | quantifier order: host before soup, T₀ first in PA, PB | same |
| `not_hostDiagonal_and_phaseA_and_phaseB` (5.1(a)) | none | D/Final.lean `diagonal_impossible` | 1/4+1/4 = 1/2 < 1 = min_z \|1−μz\| for μ ≥ 2 | true |
| `not_patchRule` (5.2) | none | FF/NoPatch.lean `no_patch` (every flavour, the seven classes and four steps supplied) | statement identical to the library's at our restated definitions | as filed |

The README targets read were all of 1.1–1.4, 2.1–2.3, 3.1–3.5, 4.1–4.3, 5.1 and 5.2 (19 sections). Their Checks were recomputed: 46 of them, including every Check of 1.2, 1.3, 1.4, 2.1, 2.2, 2.3, 3.1, 3.2, 3.3, 3.4, 3.5, 4.1, 4.2 and 5.1. Some of the values: the figure eight under φ = σα has faces {0,2}, {1}, {3}, so χ = 2; the second one-vertex map has the single face (0 3 2 1), so χ = 0; (MS) budget f(n)^32 = 2^(32·10^24·32^n·T) = f(n+1); the separator constant 1025^(32768a)(8a+1) is PlanarPricesInPositiveCharacteristic's 1025^(4096b)(4Q+1) at b = 8a, Q = 2a; the caps of types A and B differ by B(10^20 + 10^899); the 1.3 route has 2uf ≤ u² < 2^(2u) when u ≥ 2f; and there are 2^(n·N·L/2) wirings. None is false or vacuous.

The claims about the library were checked at 25d68c0:
- `Soup` has `[Nonempty Coord]`.
- D/SeparatorSpec.lean's header calls K polynomial.
- Among the Diagonal modules, only Flavor.lean, Clip.lean and GrammarExpand.lean match on the flavour, as 1.1 says.
- `no_patch` is the closed assembly 5.2 describes.

The pinned declarations were grepped:
- Mathlib: `AddCircle.norm_eq` (`Mathlib/Analysis/Normed/Group/AddCircle.lean`, giving \|x − round(p⁻¹x)·p\|), `round_le`, `norm_add_le` (generated by `to_additive` in `Mathlib/Analysis/Normed/Group/Basic.lean`), `Nat.clog` and `ZMod` (`Mathlib/Data/ZMod/Defs.lean`).
- Batteries: `Int.testBit` (`Batteries/Data/Int.lean`).
- Tau Ceti: `TauCeti.PermutationTriple.IsConnected` (n ≠ 0 ∧ pretransitive), which confirms the Check that the empty combinatorial map is not connected.

The 27 OAI26lib module and declaration locators were verified in the modules at that commit. The OAI26 locator §16, p. 77, was verified on the contents page and at the section heading.

Supplier citations:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, 1.3, 1.4, 2.1, 2.3, 3.1, 3.2, 3.3, 3.4, 3.5, 4.1, 4.2, 4.3, 5.2 | ArithmeticTensorPricesPartII §8.1 | yes, open head (#6991) | yes | scales, derivability, hosts, soups, nearness mod 2, patch rule, kits, compression, inputs (a)–(e), route steps 1–3 |
| 1.2, 3.1, 3.2, 3.4 | PlanarPricesInPositiveCharacteristic §2.1 | yes, open head (#7654) | yes | changes (i)–(v), API (integrality, composition of nearness) |
| 2.1, 2.2, 2.3, 3.5, 4.1, 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests, flows on distinct stubs, limited/sparse, panels b ≥ 1, cuts (distinct names, K ≥ 1), amounts, (a)–(g) |
| 3.2 | PlanarPricesInPositiveCharacteristic §2.3 | yes | yes | pieces; masks (f) |
| 4.2, 4.3 | PlanarPricesInPositiveCharacteristic §2.4 | yes | yes | (a_m), (c_m), (d_m), (e_m), with the classes each uses |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.5 | yes | yes | failure modulo every m ≥ 2 (see C03) |
| 2.2 | PlanarMaps §§1.1, 1.2 | yes, main | yes | `CombinatorialMap` with α fixed-point free; connectedness asks n ≠ 0; φ = σα |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | `MinorModel`, connected disjoint branch sets |

Sibling citations checked: 8 rows, 10 citations. There are no supplier additions (`additions.json` is empty), and the pull request changes nothing outside the package folder.

Dependency check:

```text
depcheck: 72 roadmaps, 261 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 54144fab0fac (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Ownership: the closest roadmaps are PlanarPricesInPositiveCharacteristic (0.73 by results) and ArithmeticTensorPricesPartII. Both are cited for what they state. Neither owns the readings as a parameter, the generalised flows and cuts, kits over any Δ, decks, looms or the named statements. The one double statement is the modulo-m instance of 5.2 (C03). No `Suggested.lean` of a readable roadmap declares a name in this namespace.

Filed text: 13 sections compared; departures: none. The filer's PlanarPricesInPositiveCharacteristic §§1, 2, 3 are followed to that roadmap's current §§2.1–2.5 and Layer 3. Limited maps, sparseness and the classes are carried as citations of PlanarPricesInPositiveCharacteristic §2.2, with the same statements. The filed coordinate set of a soup is nonempty, but the soup is carried as the citation of ArithmeticTensorPricesPartII §8.1, with the equivalence the filed text itself states (filed §5, board issue 40685). The filed headline, §12(a), is 5.1(b), and §12(b) is 5.2. The statuses are carried as filed: named statements, and "holds as far as the named statements do".

## Not verifiable

- Whether the closed terms of OAI26lib (Host.stepFlavor, PatchImpliesCompression.stepFlavor, CompressionImpliesPhaseA.stepFlavor, Recut.stepFlavor and the seven class terms) build without `sorry` at 25d68c0. No Lean was run, as the brief requires, and the truth of `not_patchRule` rests on them.
- The remark in 4.3 that the threshold of (I2_φ) is not made explicit: D/GrammarStep.lean was not read in full.

## Beyond the filed text

- 1.2(a), the comparison with `AddCircle` and its norm.
- 2.2, the comparisons with combinatorial maps and with minors.
- 3.3, the heat as a separate datum.
- 4.2(b).
- 4.3(a)–(b), the relations with the suppliers.
- Most of the Checks.

All of these were verified above.

## Source issues

- none

Source independence: 9 passages compared with 2 sources (the docstrings of D/Disk.lean, D/PatchSpec.lean, D/PatchLocal.lean, D/Soup.lean and D/SeparatorGraded.lean against 2.1, 3.1, 3.2 and 4.1, and OAI26 §16 against Scope and ownership), none shared beyond forced formulas; largest share OAI26lib, 27 of 29 locators; contents: OAI26lib is a folder of modules with no table of contents, and the layer order is the one the Needs lines force (readings → maps → values → named statements → assembly), so independent.

Research link: by the README's Summary only, this roadmap serves the Tate conjecture for surfaces over finite fields and BSD for abelian varieties over function fields, through DivisorClassesOnSurfacesOverFiniteFields and PlanarPricesInPositiveCharacteristic. The headline is the diagonal step of the OpenAI collection's tensor-price argument (OAI26lib, 2026). The README names no refereed source for the link.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"). Its headlines (patch rule, diagonal, soups, hosts, sockets) are carried by openai/math lean/OAI, verified in D/ and FF/NoPatch.lean, which meets the tests of published mathematics, personal mathematics and importance. Field: combinatorics and circuit complexity, which is mathematics. No author name matches CBirkbeck.

## For the human reviewers

- Licence: `Suggested.lean`'s `sockets`, `HostDiagonal`, `PatchRule`, `Piece` and `Host.value_eq_one_add_of_pinCount` agree in statement, and `sockets` also in name and body, with openai/math, lean/OAI/…/Diagonal (GrammarSocket.lean, Host.lean, PatchSpec.lean, Soup.lean), Apache-2.0 with an unfilled copyright notice.
- Licence: the source of every headline target, OAI26lib, is machine-written and unrefereed (repository README, as the filed text reports). Scope rests on maintainers' decision 1 alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4ca850b7782d2b738a7303c1d9744cae9045086d", "job": "RT-NoPatchRuleByDiagonalization~1b", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
