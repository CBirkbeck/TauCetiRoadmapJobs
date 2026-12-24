# Review of KTheoryLowDegrees (pull request #8458 at c93a97c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `61c175f`. The rewritten sentence of §10.2, `κ([[a,b],[c,d]])=[b/a]=[c/d]=[b/d]⁻¹` with `κ(gᵀ)=[c/a]=[b/d]=κ(g)⁻¹`, is correct and matches Bass–Milnor–Serre Theorem 6.1, step 1 (pp. 103–104); it follows from the §10.1 relations, and for the quartic residue symbol on ℤ[i] at level 16 it holds on all 182 test matrices, where the old form fails on 20. There are no findings: one small correction on untouched text (a stale sentence in the `Suggested.lean` docstring) and one format note, neither blocking, and nothing for a human to decide.

## C01 — Untouched text: the module docstring of `Suggested.lean` lists Mennicke symbols among objects absent from the pins, but the pinned Tau Ceti has them

Trusting the docstring, a reader would not look for the library's Mennicke-symbol API. The docstring of `TauCetiRoadmap/KTheoryLowDegrees/Suggested.lean` (lines 25–28) puts "relative K₁ and Mennicke symbols (Layers 1, 7 and 9–10)" among the objects "absent from these pins". Yet the pinned Tau Ceti (`f98bd9c`) has, in `TauCeti/RingTheory/MennickeSymbol/`, the admissible pairs `Ideal.MennickePair`, the predicate `Ideal.IsMennickeSymbol`, the universal group `Ideal.MennickeGroup` with its universal property `Ideal.MennickeGroup.lift`, and the two matrix identities this pull request now states.

A separate pull request could remove Mennicke symbols from that list and either say what the Layer 10 headlines still lack at the pin or state them.

## N01 — §10.2 could name the Tau Ceti declarations that already prove the corrected identities

`Ideal.IsMennickeSymbol.map_ofGL_eq_of_row_one` (`[b/a]=[c/d]`, Dedekind) and `Ideal.IsMennickeSymbol.map_ofGL_eq_inv_of_transpose` (`[c/a]=[b/a]⁻¹`, any commutative ring) are at the pin, and an `*In Tau Ceti:*` line after the paragraph would record them. This is optional: the Kubota homomorphism itself is not yet in the library, and the README names no library declarations elsewhere.

## Previous findings

The previous report reviewed a different pull request, one that added a §1.9 to Layer 1. Neither `main` nor this head has a §1.9 (Layer 1 ends at §1.4), so none of its three remarks has a passage here:

- R01 (§1.9 as a second owner of the complete-ideal `K₀` comparison): not applicable, because the passage is absent.
- C01 (that pull request's description): not applicable.
- N01 (the library-contract line added with §1.9): not applicable, because the line is absent.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §10.2 new chain `[b/a]=[c/d]=[b/d]⁻¹` | ℤ[i], level 16, quartic residue symbol; `a=−31−32i`, `b=32+16i`, `c=−416−864i`, `d=545+544i`, det 1 | `[b/a]=i`, `[c/d]=i`, `[b/d]=−i`; the chain holds on all 182 completed matrices tried | holds | none |
| old chain `[b/a]=[c/d]⁻¹` (negative control) | same matrix; same 182 matrices | `[c/d]⁻¹=−i≠i=[b/a]`; fails on 20 of 182 | false, so the correction is right | none |
| `κ(gᵀ)=[c/a]=[b/d]=κ(g)⁻¹` | same matrix | `[c/a]=−i`, `[b/d]=−i`, `κ(g)⁻¹=−i` | holds | none |
| chain from the §10.1 relations, Dedekind `A`, `u=ad−bc` | general | `bc≡−u` mod `a` and mod `d`, and `ad≡u` mod `b`, so `[b/a][c/a]=[b/d][c/d]=[b/a][b/d]=1` (Lam for the last) | holds | none |
| degenerate case `I=0` | `GL₂(A,0)={1}` | `[0/1]=[0/1]=[0/1]⁻¹=1`; `κ(1ᵀ)=1` | holds | none |
| `a=d`, the matrix of §10.2's Check | ℤ, level 2, `[[5,2],[12,5]]` | the chain gives `[2/5]=[12/5]=[2/5]⁻¹`, so `[2/5]²=1`; `C_q=1` over ℤ (BMS Thm 3.6) | consistent | none |
| Check `κ([[-1,2],[-2,3]])=1` | ℤ, level 2 | `[2/−1]=1` (unit first entry); `[−2/3]` and `[2/3]⁻¹` are trivial over ℤ | consistent | none |
| Check "transpose-invariance without the inverse is wrong" | the ℤ[i] matrix above | `κ(gᵀ)=−i≠i=κ(g)` | the Check discriminates | none |
| generality | Tau Ceti binders | `[c/a]=[b/a]⁻¹` holds under `[CommRing A]`; `[b/a]=[c/d]` needs `[IsDedekindDomain A]` (Lam); the README assumes Dedekind `A` | matches | none |
| §10.3 transpose-kernel clause (affected) | `κ(gᵀ)=κ(g)⁻¹` | `κ(g)=1 ⇔ κ(gᵀ)=1` | unaffected | none |
| BMS Theorem 6.1, step 1, p. 103 | page images of pp. 103–104 | source: `κ(α)=[c/d]=[b/d]⁻¹`, `κ(ᵀα)=κ(α)⁻¹`; proof on p. 104 via `[b/ad]` and `[bc/d]` | matches the new text | none |
| fingerprint of §10.2, `strengthened` | old and new conclusions | the conclusion changes from a false identity to a true one; this is not a rewording | the classification is right | none |
| C01: the docstring's "Mennicke symbols absent" | pinned Tau Ceti `RingTheory/MennickeSymbol/Basic.lean` | `MennickePair`, `IsMennickeSymbol`, `MennickeGroup` and `MennickeGroup.lift` are present | out of date | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.2 | §10.1 (own), near-unit reduction | yes, README line 912 | yes: the symbol is 1 when one entry is congruent to a unit modulo the other, over any commutative `A` | gives `[bc/a]=[bc/d]=[b/ad]=1` |
| §10.2 | §10.1 (own), Lam's denominator multiplication | yes, README line 916 | yes: `[b/(a₁a₂)]=[b/a₁][b/a₂]` on admissible pairs, Dedekind `A` | gives `[b/a][b/d]=[b/ad]` |

- Passages read: the changed sentence (§10.2, line 943); the affected §10.2 bullets and Checks, §10.3's transpose-kernel clause (line 973) and §10.5's image anti-isomorphism (line 1028); the roadmaps on main citing §10.2, QuasiRiemannHypothesis §8.1 (it already derives `[c/d]=[b/a]=[c/a]⁻¹`) and EllipticKTheory. No layer, heading or item of the README at `61c175f` is removed or retitled; `Suggested.lean`, `metadata.toml` (`core = true`, fits `math.KT`) and the pins are unchanged; nothing outside the folder changes but the pull request's own fingerprint record.
- Source locators, 3 checked: BMS Theorem 6.1 (p. 103), step 1 with its proof (pp. 103–104) and steps 2–6 (pp. 104–105) in the Numdam copy, formulas read from the page images because the text layer drops them; BMS Theorem 3.6 (p. 77, `C_q≅μ_m` for `m²∣q`) for the order-4 negative control. The seeded sample lies outside the changed text and none of its sections is affected; the README flags no locator as unverified.
- Library declarations opened, 7, at the pinned Tau Ceti `f98bd9c`: `RingTheory/MennickeSymbol/Matrix.lean` (`map_ofGL_eq_of_row_one`, `map_ofGL_eq_inv_of_transpose`), `Dedekind.lean` (`map_eq_of_isUnit_mul_sub_mul`), `Basic.lean` (`MennickePair`, `IsMennickeSymbol`, `MennickeGroup`, `MennickeGroup.lift`); no `sorry` in that folder, and no Kubota homomorphism in the library.
- Cross-roadmap search: on `main` and at the open heads the false form `[c/d]⁻¹` occurs only in the line of this README that the pull request replaces, so the description's claim that no other roadmap states it holds.
- Automatic checks: all passed at this head (the only note, a bare `import Mathlib`, is not a remark); dependency check `depcheck: 113 roadmaps, 513 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 61c175fedf8b (CYCLE, UNRESOLVED and HELD block)`; `lake env lean` on `Suggested.lean` exits 0 with 13 warnings, all `sorry`.
- Headline theorems: the change touches none and adds or removes no Lean declaration.
- Pull request text: the title and every sentence of the description agree with the head (the chain, the transpose derivation, the two Tau Ceti names with their generality, the fingerprint record).
- Filed text: none found.

Overlap check: I read SchemeKTheoryOperations, GeneralAlgebraicKTheory and AlgebraicKTheory (closest by vocabulary, on main and at the open heads), none of which mentions Mennicke symbols or Kubota's map. By object, I also read QuasiRiemannHypothesis §8.1 and EllipticKTheory. QuasiRiemannHypothesis is a consumer of §10.2 that rederives the same identity on its route and cites §10.2 for Kubota's homomorphism, so it is not a second owner. Nothing is shared. The overlap tool lists no other open pull request on this folder, no dropped id and no second copy.

Source independence: changed passages only; I compared 1 passage (the changed sentence of §10.2) with 1 source (BMS Theorem 6.1, step 1, pp. 103–104; Numdam text lines 1605–1626 together with the page images). The only thing they share is the forced formula `κ(α)=[c/d]=[b/d]⁻¹`; no prose is shared. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: §10.2 is Kubota's theorem (Kubota 1965) in the generality of Bass–Milnor–Serre (1967, Theorem 6.1), the rank-two step of their solution of the congruence subgroup problem. QuasiRiemannHypothesis §8.1 builds its Kubota character for cubic theta functions on it. This rests on the README's Summary and references and on BMS §6.

Scope: mainstream mathematics — the change adds no section, target or source. §10.2 is Bass–Milnor–Serre, Publ. Math. IHÉS 33 (1967), pp. 59–137, Theorem 6.1; I verified the venue on the title page of the Numdam copy. None of the cited authors matches the pull request's author.

## Not verifiable

- none

## Source issues

- **Misprint** in BMS (Bass–Milnor–Serre, Publ. Math. IHÉS 33, 1967) at Theorem 6.1, p. 103: the source says "Dedeking ring"; it should be "Dedekind ring"; affects nothing.
- **Misprint** in BMS (Bass–Milnor–Serre, Publ. Math. IHÉS 33, 1967) at step 1 of the proof of Theorem 6.1, p. 104: the displayed chain opens with κ applied to a lower-case a; it should be κ(α), the matrix; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
