# Review of CrystallineRepresentationsAndKisinModules (pull request #3533 at 73cfb5f)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `0773b4c`, so this round read the pull request's title and description, in full, against the head. Every count and list the description gives for this roadmap was recomputed and agrees with the head, with two omissions. No finding: accepted, with two small corrections (both in the description) and one format note carried over, none blocking. The points left to the human reviewers are those of the previous review.

## C01 — The description does not say that 4.1 newly names AnabelianGeometryAndNonabelianChabauty

The description names, roadmap by roadmap, each general roadmap that a README cites for the first time, also where the citation creates no dependency (for this roadmap it says so of AInfCohomology §AI.2.2 in 5.8). Four roadmap names occur in this README and not in the README on `main`: AInfCohomology, ArithmeticGaloisDuality, ClassFieldTheory and AnabelianGeometryAndNonabelianChabauty. The description accounts for the first three; the fourth appears nowhere in it. It is cited once, in the paragraph *In standard terms* of 4.1 (line 1499), for the reading of 4.1 (c) as "an extension is crystalline exactly when its class lies in `H¹_f`" (§4.6 there, which states this on `main`).

Adding one clause to the bullet "Comparisons that no proof uses" would do, for instance: "and the reading of 4.1 (c) through AnabelianGeometryAndNonabelianChabauty §4.6, a roadmap it did not cite before, in the paragraph *In standard terms* of 4.1".

## C02 — The paragraph on #4629 leaves out seven other open pull requests that carry the same conflicting change to this README

Under "Dependencies and the target list" the description states the order against #4629 and #4656 only. Merging each of #4172, #4186, #4189, #4349, #4355, #4396 and #4628 with `main` gives a copy of this README identical to the one #4629 gives: all eight move the line "*Needs:* 1.5; PadicPeriodRings §§4.2–4.3 …" of 3.1 below the paragraph that follows it, and that one hunk conflicts with this head, which rewrites the paragraph before it and merges the line into the *Needs* line of 3.1 (line 864). A reader of the description would expect a conflict with #4629 alone.

The sentence on #4629 would be right for this README if it read "#4629 and the seven other open pull requests that carry the same change to 3.1 of CrystallineRepresentationsAndKisinModules (#4172, #4186, #4189, #4349, #4355, #4396, #4628)"; the order it gives (neither first, the second brought up to date) serves for all eight.

## N01 — The dependency line of 3.1 does not name the suppliers of the Bloch–Kato groups that 3.1 defines

Unchanged from the previous review: the *Needs* line of 3.1 (line 864) lists PadicPeriodRings, ArithmeticGaloisRepresentations and Mathlib, while the item "The finite condition" of 3.1 takes `H¹_f(K, V)` from SelmerIwasawaCohomology §4.9 and PadicHodgeRegulators §1.1 and `H^i(K, M)` from ArithmeticGaloisDuality Layer R02.1. Adding these three to the line would let a reader of 3.1 find the groups it tells them to reuse.

## Previous findings

The previous review, of `0773b4c`, had no finding (R), no small correction, one format note and two questions.

- N01 of the previous review — not repaired: the *Needs* line of 3.1 reads "1.3, 1.5; PadicPeriodRings §4.1, §4.2, §4.3; ArithmeticGaloisRepresentations §1.5; Mathlib". Written again above as N01.
- First question (does the description name AInfCohomology and AnabelianGeometryAndNonabelianChabauty) — answered by reading the whole description: AInfCohomology §AI.2.2 is named, with "which the roadmap did not cite before and on which no section rests"; the second roadmap is not named (C01).
- Second question (the order against the other open pull requests) — answered: the order is stated for #4629 and #4656, not for the seven others (C02).

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| Description: "counts of cocycles have become counts of classes … 4.2 (a), with `rk T^Γ` where the module of cocycles had `rk T`" | `ℤ_p`, `ℤ_p(1)` over `ℚ_p`, `n = 1` | classes: `0 + 1 = 1`; `1 + 0 = 1`. Cocycles: `0 + 1 = 1`; `1 + 1 = 2` | unramified line, rank 1; completed units, rank 1; plus `B¹ ≅ T/T^Γ`: rank 0, rank 1 | agrees with 4.2 (a) and its *Method* paragraph |
| Description: Layer 7 has six sections and 29 lettered statements, all kept | letters of 7.1–7.6 at `main` and at the head | head: 7, 7, 4, 5, 3, 3 = 29; titles equal except 7.5 | `main`: 7, 7, 4, 5, 3, 3 = 29 | true |
| Description: 22 statements under new letters, two merged into 1.3, five used by no proof | letters added per section, head against `main` | 1.4 (f), (g); 1.5 (e); 2.1 (a), (b); 3.1 (a), (b); 3.4 (g)–(j); 3.5 (c)–(h); 3.7 (g), (h); 4.1 (e), (f); 4.2 (d): 22 | `22 + 2 + 5 = 29` | true |
| Description: thirteen headings retitled (the title, Layers 4, 5, ten sections) | headings at `main` and at the head | 13 removed, 13 added; no section number removed or added | list in the description: 1 + 2 + 10 = 13, the same ones | true |
| Description: table row of newly cited general roadmaps | *Needs* paragraphs of Layers 1–6, head against `main` | 1.4, 1.5, 2.5, 3.5 PadicPeriodRings; 1.5, 3.5, 3.7 Noncommutative…; 3.4, 5.7 PadicHodgeTheory; 3.1, 3.4 ArithmeticGaloisRepresentations; 2.1, 3.4, 5.6, 5.8 FiniteFlat…; 4.1, 4.2 PadicHodgeRegulators | the row lists these; 4.1, 4.2 also gain ArithmeticGaloisDuality, ClassFieldTheory, covered by the sentence after the table | agrees |
| Description: six roadmaps of the family cited Layer 7 and now cite the proving sections | citations of 7.x of this roadmap in the 24 sibling READMEs | `main`: 8, 5, 9, 6, 9, 13 in six READMEs; head: 0 in all | — | true |
| Description: PadicPeriodRings cites 7.1 (f), 7.2 (a), 7.2 | PadicPeriodRings README on `main` | "§§7.1(f), 7.2(a)" and "§7.2" there | 7.1 (f), 7.2 (a) exist at the head under these letters | citations stay valid |
| Description: no section of Layers 1–6 needs Layer 7 | every *Needs* paragraph before Layer 7 | no item 7.1–7.6 (one match is the supplier id §R07.P7.1) | — | true |
| Description: 4.1 (c) in standard terms (the passage of C01) | AnabelianGeometryAndNonabelianChabauty §4.6 on `main` | 4.1 (c): extension crystalline when its connecting map lands in `H¹_f` | §4.6: for `V` crystalline, class in `H¹_f` exactly when the extension is crystalline | supported; unnamed in the description |
| Description: conflicts with other open pull requests | nine pull requests, each merged with `main`, then three-way merge of this README | #4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629: one identical hunk (3.1) each; #4656: 20 hunks | description names #4629 and #4656 | seven unnamed (C02) |

The rows of the previous review for the statements of the folder, which is unchanged, stand as in the previous review, of `0773b4c`.

- The folder: 0 changed lines since `0773b4c`. Outside it, ten files of the family changed (nine READMEs and one `Suggested.lean` of siblings, and the family index); none of their added or removed lines mentions this roadmap.
- Description read in full (its live text, 51,077 characters), not only the quoted part; pull request is a draft, as it says.
- Cross-roadmap citations resolved in this round: AnabelianGeometryAndNonabelianChabauty §4.6 and PadicPeriodRings (lines 438–439, 492–493) on `main`.
- `Suggested.lean` against `main`: docstring lines only; no declaration, so no signature comparison and no one-tactic probe apply. Elaboration at the pins: no message.
- Direction check: `depcheck: 46 roadmaps, 205 edges, 0 problem(s)`. The automatic checks all passed on this head. Outside the family's folders the pull request changes nothing.
- Seeded sample: no sampled section lies in a changed passage (there is none); not read again.
- Record against `main`: 7 layers, 0 removed, 2 retitled under their numbers (Layers 4 and 5); no section number removed or added.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, BreuilKisinModules, PadicPeriodRings (`main`; open revision of the last two in #4656); owners as in the previous review (Bloch–Kato groups: SelmerIwasawaCohomology and PadicHodgeRegulators; period rings and the crystalline predicate: PadicPeriodRings; Kisin's functor: FiniteFlatGroupsAndIntegralPadicHodgeTheory; `H¹_f(Γ, T)` over `G_p`, charts and `N(L)` by forms: here); nothing owned twice. No open pull request drops an id this README cites, and this pull request drops no id that others cite.

Source independence: changed passages only: 0 passages compared (the folder is unchanged since `0773b4c`); largest share [ShortProof], 36 pointer blocks, not read in this round; the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: 4.1–4.2 state the Bloch–Kato finite condition and its dimension formula (Bloch–Kato 1990) on lattices; 5.6–5.8 identify the route's module with Kisin's Breuil–Kisin module (Kisin 2006) and its Frobenius twist with the Breuil–Kisin–Fargues module (Bhatt–Morrow–Scholze 2018); Layer 3 ties admissibility to Fontaine's crystalline representations (Caruso 2019). Rests on the README's Origin lines and Caruso2019.

## Not verifiable

- [ShortProof] at the declarations named under 4.1 and 4.2: the statements the *Method* paragraphs attribute to the formal proof were not compared with it in this round.
- Bloch–Kato 1990, Kisin 2006, Bhatt–Morrow–Scholze 2018, Colmez 1998 and Fontaine 1994 at their locators: read only through the supplier sections cited.
- The description's figures for the umbrella `GRH` (items, roadmaps, dependencies) and its statements about the other 24 roadmaps of the family: outside this folder's review.

## Source issues

- none

## For the human reviewers

- The decision on modules of cocycles was applied: Layer 4, 3.1, 3.5 (f), 7.2 (d) and 7.5 are stated on classes under their old numbers; `Z_f(T)` stands only in *Method* paragraphs and the last sentence of 4.1 (f). No remark raised.
- Record: Layers 4 and 5 and ten sections are retitled under their numbers (README; the description lists them).
- 4.1 (e), the continuity of every cocycle with a primitive in `B_max ⊗ T`, and 5.6 (a) with the first statement of 5.8 are not in the formal proof; they rest on the README's proof routes, recomputed in the previous review.
- Nine other open pull requests change this README and conflict with this head; the description gives an order for #4629 and #4656 only (C02).
- Not tested: [ShortProof], the source with the largest share of the locators (36 pointer blocks), was not read in this round.
- The description says the pull request stays a draft and that the same step is planned for the other roadmaps of the family.
