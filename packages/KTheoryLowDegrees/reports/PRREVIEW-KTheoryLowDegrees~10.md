# Review of KTheoryLowDegrees (pull request #8458 at c93a97c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `61c175f`. The one rewritten sentence of §10.2, `κ([[a,b],[c,d]])=[b/a]=[c/d]=[b/d]⁻¹` with `κ(gᵀ)=[c/a]=[b/d]=κ(g)⁻¹`, was rederived from the relations of §10.1, tested on the quartic residue symbol of ℤ[i] at level 16 (it holds on all 672 matrices tried; the form it replaces fails on 200 of them), and compared with Bass–Milnor–Serre Theorem 6.1 and with the two declarations of the pinned Tau Ceti that prove its two halves. There is no finding: accepted, with one small correction on untouched text (an out-of-date sentence of the `Suggested.lean` docstring) and one format note, neither blocking, and nothing for a human to decide.

## C01 — Untouched text: the module docstring of `Suggested.lean` counts Mennicke symbols among the objects absent from the pins, and the pinned Tau Ceti has them

A reader who trusts the docstring will not look for the library's Mennicke-symbol API, and cannot tell why no Layer 10 statement is given. The docstring of `TauCetiRoadmap/KTheoryLowDegrees/Suggested.lean` (lines 25–28) lists "relative K₁ and Mennicke symbols (Layers 1, 7 and 9–10)" among the "objects absent from these pins". The pinned Tau Ceti (`f98bd9c`) has, under `TauCeti/RingTheory/MennickeSymbol/`, the admissible pairs `Ideal.MennickePair`, the predicate `Ideal.IsMennickeSymbol`, the universal group `Ideal.MennickeGroup` with `Ideal.MennickeGroup.lift`, and the two matrix identities this pull request states.

This pull request did not write that sentence and is not asked to change it. A separate pull request would take Mennicke symbols out of the list and say what the Layer 10 headlines still lack at the pin (Kubota's homomorphism itself is not in the library), or state them.

## N01 — §10.2 could name the Tau Ceti declarations that prove the corrected identities

`Ideal.IsMennickeSymbol.map_ofGL_eq_of_row_one` (`[b/a]=[c/d]`, Dedekind domain) and `Ideal.IsMennickeSymbol.map_ofGL_eq_inv_of_transpose` (`[c/a]=[b/a]⁻¹`, any commutative ring) are at the pin; an `*In Tau Ceti:*` line after the paragraph would record them. Offered only: the item as a whole (the homomorphism) is not realised yet.

## Previous findings

The previous review read this same head and had no finding. Its two remarks stand as they were, since the head is unchanged: its C01 (the docstring sentence, untouched text) is C01 above, not repaired and not asked of this pull request; its N01 is N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §10.2 chain `[b/a]=[c/d]=[b/d]⁻¹` | ℤ[i], level 16, quartic residue symbol; `a=−47−48i`, `b=−48−16i`, `c=19936+752i`, `d=13617−6352i`, `ad−bc=1` | `[b/a]=i`, `[c/d]=i`, `[b/d]=−i`; holds on 672 of 672 matrices with `N(a)`, `N(d)` prime | holds | none |
| the replaced form `[b/a]=[c/d]⁻¹` (negative control) | same 672 matrices | on the matrix above `[c/d]⁻¹=−i≠i`; holds on 472, fails on 200 | false; the correction is needed | none |
| `κ(gᵀ)=[c/a]=[b/d]=κ(g)⁻¹` | same matrix; same 672 | `[c/a]=−i`, `[b/d]=−i`, `κ(g)⁻¹=−i`; 672 of 672 | holds | none |
| derivation from §10.1, `u=ad−bc` a unit | general Dedekind `A` | `bc≡−u` mod `a` and mod `d`: `[b/a][c/a]=[b/d][c/d]=1` (numerator multiplication, near-unit); `ad≡u` mod `b`: `[b/a][b/d]=[b/ad]=1` (Lam) | holds | none |
| generality of each equality | commutative ring vs Dedekind | `[c/a]=[b/a]⁻¹`, `[c/d]=[b/d]⁻¹` need no Dedekind hypothesis; `[b/a]=[c/d]` uses Lam's rule, Dedekind; the sentence assumes Dedekind `A` | matches | none |
| degenerate `I=0` | `GL₂(A,0)={1}` | all four symbols are `[0/1]=1`; `1=1=1⁻¹` | holds | none |
| symbol of order ≤2, `A=ℤ` | level 2, `[[5,2],[12,5]]` (the matrix of the Check) | `a=d` forces `[2/5]=[2/5]⁻¹`; over ℤ every symbol is trivial, so `1=1` | consistent with both Checks | none |
| Check "transpose-invariance without the inverse is wrong" | the ℤ[i] matrix above | `κ(gᵀ)=−i≠i=κ(g)` | the Check discriminates | none |
| §10.3 kernel-transpose clause and Kubota instance (affected) | `κ(gᵀ)=κ(g)⁻¹` | `κ(g)=1 ⇔ κ(gᵀ)=1`; BMS: step 1 of 6.1 gives (8.3)₂ (BMS line 1784) | unaffected by the change | none |
| QuasiRiemannHypothesis §8.1 (cites §10.2) | its `κ(σ)=(c/d)_n`, a power of `σ↦[b/a]`, also `(c/a)_n⁻¹` | agrees with the new chain (`[c/d]=[b/a]=[c/a]⁻¹`); contradicted the replaced form | consistent | none |
| BMS Theorem 6.1 and step 1, pp. 103–104 | text layer of the Numdam copy | statement `κ(a b; c d)=[b/a]`, step 1 ends `κ(ᵗα)=κ(α)⁻¹`; step 2 uses (1) as `[−c/d]=κ(α)` for conjugation by the Weyl element | supports the new text | none |
| fingerprint kind of §10.2, `strengthened` | old and new conclusion | the conclusion changes (a false identity to a true one, plus `[b/d]⁻¹`): not a rewording | kind is right | none |
| C01: docstring "Mennicke symbols absent" | pinned `TauCeti/RingTheory/MennickeSymbol/Basic.lean`, `Matrix.lean` | `MennickePair`, `IsMennickeSymbol`, `MennickeGroup`, `MennickeGroup.lift` present, no `sorry` | out of date | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.2 | §10.1 (own), near-unit reduction and numerator multiplication | yes | yes, over any commutative `A` | gives `[bc/a]=[bc/d]=1` |
| §10.2 | §10.1 (own), Lam's denominator multiplication | yes | yes, Dedekind `A`, admissible pairs | gives `[b/a][b/d]=[b/ad]=1` |

The changed section cites no other roadmap.

- Passages read: the changed sentence (README line 943), the §10.2 bullets and Checks, §10.3's extension conditions and §10.5's image anti-isomorphism; README at `61c175f` against the head: no layer, heading, item or Lean declaration removed or retitled; nothing outside the folder changes except the pull request's own fingerprint record; `metadata.toml` has `core = true` (`math.KT`).
- Source locators checked in the BMS text (Numdam copy): Theorem 6.1 p. 103, steps 1–6 pp. 103–105 (running heads 103, 104, 105); for the affected sampled target §10.3: Lemma 7.3, Theorems 7.4–7.5 (p. 106), (8.1)–(8.4), Propositions 8.5–8.6 (p. 107), Lemma 8.8 (pp. 108–109), with (7.2)ₙ read as "n−1 defines a stable range". The other fourteen sampled targets lie outside the changed and affected text; the README flags no locator as unverified.
- Library declarations opened at the pinned Tau Ceti `f98bd9c`, 6: `Ideal.IsMennickeSymbol.map_ofGL_eq_of_row_one`, `Ideal.IsMennickeSymbol.map_ofGL_eq_inv_of_transpose` (`RingTheory/MennickeSymbol/Matrix.lean`), `Ideal.MennickePair`, `Ideal.IsMennickeSymbol`, `Ideal.MennickeGroup`, `Ideal.MennickeGroup.lift` (`Basic.lean`); binders as the description says.
- Cross-roadmap: on `main` and at the open heads the form `[c/d]⁻¹` occurs only in the README line this pull request replaces; citers of §10.2 on main are QuasiRiemannHypothesis §8.1 and EllipticKTheory, neither restating the false form.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 110 roadmaps, 500 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 61c175fedf8b (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean`: exit 0, 13 warnings, all `sorry`.
- Headline theorems and downstream use: the change touches no headline and no Lean declaration; `Suggested.lean` is unchanged.
- Pull request text: title and description agree with the head (the chain, the transpose derivation, the two library names and their generality, the `strengthened` record, "one sentence of §10.2").
- Filed text: none found.

Overlap check: read SchemeKTheoryOperations, GeneralAlgebraicKTheory, AlgebraicKTheory (closest by vocabulary, on main and open); none states Mennicke symbols or Kubota's map; by object also QuasiRiemannHypothesis §8.1 and EllipticKTheory, consumers of §10.2 and not owners; nothing shared. No other open pull request changes this folder, no dropped id, no second copy.

Source independence: changed passages only; 1 passage (the changed sentence of §10.2) compared with 1 source (BMS Theorem 6.1, step 1; BMS lines 1605–1630); shared: only the formula the mathematics forces, no prose. Arrangement not compared: no layer added, removed or reordered.

Research link: §10.2 is Kubota's theorem (Kubota 1965) in the generality of Bass–Milnor–Serre (1967, Theorem 6.1), the rank-two step of their solution of the congruence subgroup problem; QuasiRiemannHypothesis §8.1 builds its Kubota character on it. Rests on the README's Summary and references and on BMS §6.

Scope: mainstream mathematics — the change adds no section, target or source. §10.2 is Bass–Milnor–Serre, Publ. Math. IHÉS 33 (1967), pp. 59–137, Theorem 6.1; venue read from the Numdam copy (title and running heads). None of the cited authors matches the pull request's author.

## Not verifiable

- The glyphs of the displayed chain in step 1 of BMS Theorem 6.1 (pp. 103–104): the text layer of the Numdam scan garbles the symbols and no page renderer was available; the surrounding text and the use of (1) in step 2 were read instead.
- The description's statement that the error report is merged in the library at a named commit: not checked; the declarations it names were opened at the pin.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
