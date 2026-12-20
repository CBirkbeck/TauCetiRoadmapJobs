# Review of EquivariantKhovanovHomology (pull request #3774 at 3948207)

**Verdict:** accepted

**Summary.** Accepted: the 20 lines changed since `f1c32b5` settle both small corrections of the previous review (the canonical colouring is now stated as Rasmussen's and Bar-Natan–Morrison's with the colours exchanged, and §6.3 says exactly which linking data Lee homology determines), and each new sentence was recomputed against the sources and holds. Three format notes of the previous review are still open; none blocks. The human reviewers decide whether three planned proofs of the Milnor conjecture are wanted.

## N01 — A stray apostrophe in the first page of §6.2

Line 778: `Khⁱ'ᵖ(D; k)` should read `Kh^{i,p}(D; k)`.

## N02 — The reference list omits Rasmussen's Corollary 3.7

§7.1 (line 870) cites "Corollaries 3.6–3.7"; the entry for Rasmussen in the references (line 1250) lists "Corollaries 1, 3.6".

## N03 — "whose route … the roadmap follows" in the docstring of `sliceGenus_torusKnot`

A roadmap names its route and its inputs and does not say that it follows a source (`Suggested.lean`, lines 103–104). "whose route through Rasmussen's invariant is the one of README §7.5" would say the same.

## Previous findings

The previous review, of `f1c32b5`, had no finding (R). Its small corrections and format notes at this head:

- C01 — repaired: §5.3 "This is Rasmussen's rule with the colours exchanged … his label `a = 1 + X` is `2e_α` and goes to the circles with `nest(c) + ccw(c)` even"; §5.2 says the same of Bar-Natan–Morrison.
- C02 — repaired: §6.3 "the dimensions of the homology of `C(D; A_{h,t})` in each cochain degree determine the multiset of the numbers `lk(E, L ∖ E)`".
- N01 — not repaired: line 778 still has `Khⁱ'ᵖ(D; k)`; written again above.
- N02 — not repaired: the reference entry still lists "Corollaries 1, 3.6"; written again above.
- N03 — not repaired: the docstring still reads "the roadmap follows"; written again above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| §5.3 canonical colouring against Rasmussen §2.4 (changed) | Lee's `α = 1`, `β = −1`; orientation `o` and its reverse | `a = v₋ + v₊ = 1 + X = 2e_α` on even circles (rasmussen2010 lines 171, 190–194); README gives `α` to odd circles; reversing `o` flips `ccw`, keeps `nest` | holds: exchange of colours = reversal of `o` |
| §5.3 "Rasmussen's `s_o` is a unit multiple of the `s_ō` here" (changed) | `k` circles labelled `a`, `l` labelled `b` | `b = X − 1 = −2e_β`; factor `2^k·(−2)^l`, a unit since `α − β = 2` is one | holds |
| §5.2 colouring against Bar-Natan–Morrison (changed) | `r = (1 + b)/2`, `g = (1 − b)/2`, `b² = 1` | `e_α = (X + 1)/2 = r`, `e_β = (X − 1)/(−2) = g`; their outer region green (barnatanmorrison2006 lines 245, 356–357), README's `α` | holds: exchanged, as now stated |
| §6.3 multiset of linking numbers (changed) | two components; Hopf link; split link | subsets `∅, {1}, {2}, {1,2}` give `0, lk, lk, 0`: dimensions `2` in degree `0`, `2` in degree `2·lk`; Hopf `2, 2` in degrees `0, 2`; split: `4` in degree `0` | holds; determines `lk(K₁, K₂)` |
| `card_le_rank_khovanovHomology` (cites the changed sentence) | `i` with no `E`; constant `E` | `0 ≤ …`; `E = ∅` and `E = ` all give degree `0` | unchanged, consistent with §6.3 |

The rows for the untouched statements stand as in the previous review, of `f1c32b5`.

- Source locators checked against the text: 3 (Rasmussen §2.4; Bar-Natan–Morrison Lemma 4.1 and the proof of Proposition 1.3 in §5).
- Cross-roadmap citations resolved for the changed passages: KhovanovHomology §§8.2–8.3 and EquivariantGlNLinkHomology §§1.3, 1.4, 5.1, 5.2, 7.1 on main; GlNLinkHomologyFunctoriality §§7.1, 9.3, 9.4 at its open head. All headings exist.
- Internal consistency: §1.6's Check for Lee's theory gives `e_α = (1 + X)/2`, `e_β = (1 − X)/2`, the values the two new sentences use.
- Dependency check: `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives three `sorry` warnings and nothing else; the file is unchanged since `f1c32b5`.
- `metadata.toml` now has `core = true` under `topic = "math.GT"`: correct for a roadmap in topology.
- The pull request's title and description: no sentence contradicted by this head; the change since `f1c32b5` adds no section, target, supplier or declaration that they would have to state.
- Overlap check: read EquivariantGlNLinkHomology, GlNLinkHomologyFunctoriality, KhovanovHomology; ownership as in the previous review (split idempotents: EquivariantGlNLinkHomology §§1.3–1.4, cited; `s_N` and the slice-torus deduction: GlNLinkHomologyFunctoriality §§9.3–9.4, cited; `s^F` over every field: here); the change moves no object.

Source independence: changed passages only; 3 passages compared with 2 sources, none shared beyond formulas and standard names; largest share rasmussen2010, 19 of 56 locators; arrangement not compared again (no layer added, removed or reordered).

Research link: Layer 7 is Rasmussen's `s` (Rasmussen 2010) on Lee's deformation (Lee 2005), by Bar-Natan–Morrison's proof (2006) over Khovanov's rank-two Frobenius extensions (2006), in characteristic two after Lipshitz–Sarkar (2014); it reproves Kronheimer–Mrowka (1993) and feeds Piccirillo's Conway-knot argument (2020). Rests on the README and the sources read.

Scope: mainstream mathematics — knot theory; headlines in Lee, Adv. Math. 197 (2005), Rasmussen, Invent. Math. 182 (2010), Khovanov, Fund. Math. 190 (2006), Bar-Natan–Morrison, Algebr. Geom. Topol. 6 (2006). The last venue read on the source's first page; the others from the DOIs of the source manifest, their arXiv texts read.

Scope tests in full (the previous report carried no such line): the field is low-dimensional topology; every headline (Lee's theorem, the Lee spectral sequence, Rasmussen's invariant and its slice-genus bound, the Milnor conjecture, Lee's thinness theorem) is stated in the refereed articles above; the pull request's author is a coauthor of one cited source, Bar-Natan–Morrison, which is a refereed article, and no statement rests on an unrefereed manuscript or repository of the author; the targets are used by Piccirillo, Ann. of Math. 191 (2020), and Lipshitz–Sarkar, Duke Math. J. 163 (2014), and the lowest rung stands on Tau Ceti's Khovanov complex over the dual numbers and Mathlib's `AdjoinRoot`.

## Not verifiable

- Lewark–Lobb, Theorem 1.2, and Lewark, Proposition 2.6 (§7.1, the comparison with `s₂`): not in the texts available to this review; not opened. Untouched by the change.
- Kronheimer–Mrowka: recorded as uncertified, cited for attribution only.
- The published versions of Rasmussen, Lee, Khovanov and Bar-Natan–Morrison: only the arXiv texts were read (Bar-Natan–Morrison in v4). The figures of Bar-Natan–Morrison's relations (2–1) and (2–2) are not in the text extraction; that their dot is `X` rests on the relations in words (dotted sphere `1`, `b² = 1`).
- The section check could not resolve nine citations when the worker ran it; see the next line.

Automatic checks set aside as false positives: nine citations of EquivariantGlNLinkHomology (§§1.3, 1.4, 5.1, 5.2, 7.1) and GlNLinkHomologyFunctoriality (§§7.1, 9.3, 9.4) reported as naming no roadmap. The first roadmap is on main and the second is an open pull request earlier in the merge order; each cited heading exists there. The branch's own tree predates both, which is all the check saw.

## Source issues

- none

## For the human reviewers

- Three roadmaps plan a proof of the slice-genus Milnor conjecture: CombinatorialHeegaardFloer §3.10 on main (through `τ`), GlNLinkHomologyFunctoriality §9.3 (through `s_N`) and §7.5 here, with `sliceGenus_torusKnot` in `Suggested.lean`. README lines 62–64 call this deliberate.
- The source with the largest share of locators (rasmussen2010) was checked in its arXiv version only; the published text is paywalled.
- The pull request's author is a coauthor of one cited source (Bar-Natan–Morrison, Algebr. Geom. Topol. 6 (2006), refereed), which carries the proof route of Layer 5.
