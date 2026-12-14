# Review of KLRAlgebras (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 74 lines changed since `e08abbd` finds no finding. The previous small correction is repaired (the surjectivity item of §5.2 now cites §3.1 for Frobenius reciprocity), the reworded sentence on Matsumoto's theorem in §0.1 is true at the pinned Mathlib, and the five shortened names in the Provenance section say what they said before. One format note is carried over (the *Needs:* line of §3.2 still omits §4.1); it does not block, and nothing is left for the human reviewers.

## N01 — The *Needs:* line of §3.2 omits §4.1, though the section identifies its shift with the twist defined there

The Mackey item still says its shift "equals the twist `q^(−(|x₂|, |x₁′|))` of §4.1" (line 517), while the *Needs:* paragraph under it (line 528) lists §3.1, Layer 2 and §§0.3, 1.1 only. Someone taking §3.2 alone meets a pointer into Layer 4 that the line does not announce. Would either append "§4.1 (the twist, for this comparison only)", which creates no cycle since §4.1 rests on Layer 2 alone, or drop the clause, the shift `−(μ, ν − λ + μ)` being stated explicitly anyway.

## Previous findings

The previous review (at `e08abbd`) had no finding. Its two other remarks:

- C01 — repaired: "with `εᵢ = 2`. *Needs:* §4.2, §4.3, 5.1, §3.1 (Frobenius reciprocity)." (§5.2, line 788); §3.1 is titled "Induction, restriction and Frobenius reciprocity" and states the adjunction used.
- N01 — not repaired: "equals the twist `q^(−(|x₂|, |x₁′|))` of §4.1" with *Needs:* "§3.1; Layer 2 (the basis theorem); §§0.3, 1.1"; repeated above as N01, not blocking.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §5.2 surjectivity item, *Needs:* now "§3.1 (Frobenius reciprocity)" | the item's use at line 783; `A₂`, `ν = 2αᵢ+αⱼ`, `m = 1` | uses `Hom(Ind(P′ ⊠ P(i^(m))), L″) = Hom(P′ ⊠ P(i^(m)), Res L″)`; §3.1 states `Ind ⊣ Res`; `θᵢθⱼθᵢ = θᵢ^(2)θⱼ + θⱼθᵢ^(2)` for `aᵢⱼ = −1` matches the Check | holds; citation lands on its object | none |
| §0.1 "Mathlib's `CoxeterSystem` lacks Matsumoto's theorem" | pinned Mathlib, searched for the theorem by name and object | only hit: the TODO list of `Mathlib/GroupTheory/Coxeter/Basic.lean` ("State and prove Matsumoto's theorem"); no declaration | true at the pin | none |
| §0.1 *Needs:* `TauCeti.matsumoto`, `TauCeti.permCoxeterSystem` | pinned Tau Ceti | `theorem matsumoto {G} [Monoid G] (f : B → G)` in `TauCeti/GroupTheory/Coxeter/Matsumoto.lean` (monoid form, as the sentence says); `permCoxeterSystem` in `TauCeti/GroupTheory/Perm/Coxeter.lean` | both exist where cited | none |
| Provenance: five short names "in `KLR.KLRAlgebra`" | old against new line, name by name | `center_eq` (twice), `prop_2_12`, `thm_3_17`, `thm_3_17_G0`, `projective_FE`: each new phrase names the same declaration as the old qualified name; 0 old forms left | same content; count "five" in the description right | none |
| §3.2 shift against the §4.1 twist (N01) | `|x₂| = μ`, `|x₁′| = ν−λ+μ` | `q^(−(μ, ν−λ+μ))` on both sides; lines 517 and 528 unchanged | holds; §4.1 not in the *Needs:* line | N01 |

The rows of the previous review for untouched statements stand as in that review, of `e08abbd`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.2 (changed line 788) | no other roadmap (§4.2, §4.3, 5.1, §3.1 of this one) | yes, all four sections at this head | yes: §3.1 states `Ind_(ν,ν′) ⊣ Res_(ν,ν′)` | the changed lines of §0.1 and Provenance cite no roadmap either |
| §5.1 (untouched, beside the change) | QuantumEnvelopingAlgebras §§1.0, 1.3a | yes, on main ("1.0 The algebra f", "1.3a The Serre presentation theorem") | yes | as in the previous review |

- Changed lines read: 14 of `README.md` (7 replaced lines: §0.1, §5.2, one Provenance bullet, four Provenance table rows). The other 60 changed lines are the generated `STATUS.md` and `PROGRESS.md` that the merge of main brought; against main the folder differs in `README.md` only (39 insertions, 17 deletions).
- Library declarations opened at the pin: 3 (`TauCeti.matsumoto`, `TauCeti.permCoxeterSystem`, Mathlib's Coxeter TODO list).
- Cross-roadmap citations resolved: QuantumEnvelopingAlgebras §§1.0, 1.3a on main; four citations of this roadmap's Layer 3 on main still resolve (the layer keeps its id and title).
- Dependency check: `depcheck: 24 roadmaps, 103 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all pass for the folder. Elaboration of `Suggested.lean` at the pins: 17 `sorry` warnings and nothing else; the diff does not touch the file.
- Record: merge base against head, 7 layers with the same ids and titles, 0 headings removed, 4 added; no Lean declaration removed or added.
- Pull-request text: the entry "KLRAlgebras: 3 → 4. Two passages are also reworded without change of content …" agrees with the head (Layer 3 has four sections; §0.1 and five Provenance names as described); with §5.2 repaired the description's rule on single-section citations now holds in this folder without exception.
- Seeded sample: of the sampled sections only §0.1 and §5.2 fall in the changed passages; both checked above. The others are untouched since `e08abbd`.

Overlap check: read KacMoodyPartII, QuantumEnvelopingAlgebras, KacMoody (main) and TensorProductAlgebrasAndKnotHomology, TwoKacMoodyAlgebras as in the previous review; induction, divided powers and the Serre decomposition are owned here; `f` and its Serre presentation are QuantumEnvelopingAlgebras', `f_A` and `V_A(λ)` KacMoodyPartII's, both cited here; nothing else shared, and the change moves no ownership.

Source independence: changed passages only; 7 passages (one sentence of §0.1, one *Needs:* item, five reworded Provenance names) compared with 1 text (Mathlib's Coxeter file, for the §0.1 sentence), none shared; they cite no source locator. Largest share of the README's locators Kang–Kashiwara, not reopened; arrangement not compared (the diff adds, removes and reorders no layer).

Research link: Layers 2 and 5 are the basis and categorification theorems of Khovanov–Lauda (2009, 2011) and Rouquier (2008, 2012); §3.4 is Rouquier's categorical Serre relation (2-KM Lemma 3.13, Prop. 4.2), which Kang–Kashiwara (2012) use for Layer 6. Rests on the README's references and the three sources read.

## Not verifiable

- The five Provenance names were compared with the previous wording only; the external formalization was not opened at its commit (the change rewords, and claims nothing new about it).
- The locators of the sampled sections outside the changed passages were not reopened: untouched since `e08abbd`.
- The other open pull request that changes this folder was not read (its head was not given); the overlap report says the two merge cleanly.

## Source issues

- **Error** in Khovanov–Lauda I (arXiv:0803.4121v2) at Proposition 2.16, printed p. 32: the source says the truncated algebra is a free graded left module, on basis elements that are sums over all colourings and so not homogeneous; it should be free as an ungraded module and graded projective, not graded free; affects nothing.

## For the human reviewers

- none
