# Review of BraidedFusionAndModularData (pull request #7707 at b6f4522)
**Verdict:** accepted

**Summary.** An incremental re-review of the 20 README lines changed since `e5ff183`, and of the title and description against this head. The change adds a clause on §1.3 to the opening overview and five source locators to §1.3; each locator was read in the source and supports the sentence it is attached to, and the new overview clause says what §1.3 states, with its hypotheses. No finding. Two small corrections (the description's list of conflicts, and the missing fingerprint record) and two format notes carried from the previous review, none blocking; nothing is left for a human to decide.

## C01 — The description's list of conflicts with #6418 misses the opening overview

The description says of #6418 that the two "conflict textually in the reference list and at the end of `Suggested.lean`". At this head there is a third place: the last sentence of the opening overview. This head rewrites it to "Layers 0–1 build centralizers, S-data and the invertible-object results of §1.3; Layers 2–3 prove …" (README lines 21–24), and #6418 extends the same sentence with its Layer 4. A three-way merge of the README at the merge base, this head and the head of #6418 gives two conflict blocks, that sentence and the [DGNO] reference entry. The other statements hold as written: #6762 conflicts in the `From PivotalSpherical` paragraph and the [DGNO] entry, #6845 in the [DGNO] entry and at the end of `Suggested.lean`, and #6759 merges cleanly. The sentence would be right as "…they conflict textually in the last sentence of the opening overview, in the reference list and at the end of `Suggested.lean`."

## C02 — The fingerprint changes the description announces are not classified

The description says that the edit of the opening changes the fingerprint of "the four layers and ten sections the roadmap has on main" and that these need a record under `goals/fingerprint-changes/` classifying them as editorial. The count is right (Layers 0–3 and §§0.1, 0.2, 1.1, 1.2, 2.1, 2.2, 2.3, 3.1, 3.2, 3.3, each through the opening material only), and `editorial` is the right kind, since no statement of those fourteen units changed between the merge base and this head. But the pull request contains no such record: it changes nothing outside the roadmap folder, so all fourteen stand unclassified. `tauceti-roadmap fingerprints --pr 7707 --kinds FILE` writes the entries; each is `editorial`.

## N01 — The module docstring of `Suggested.lean` still describes two blocks

Lines 14–15 say "The numerical block over ℂ and the GeneralField block over k state README §§1–3". The file has a third, the `Invertible` block for §1.3, which assumes no pivotal structure; a clause naming it would keep the docstring a description of the file.

## N02 — The three Lean names of §1.3 do not appear in the README

§1.3 names no declaration, while §3.3 names its Lean counterparts. A line after the statements of 1.3 naming the three theorems of the `Invertible` namespace would let a prose statement be matched to its formal one.

## Previous findings

The previous report (of `e5ff183`) had no finding (no R01). Its small corrections and format notes:

- C01 (Summary silent on §1.3) — repaired: "§1.3 identifies the invertible objects of a nondegenerate braided fusion category with the tensor automorphisms of its identity functor, so that such a category with no nontrivial invertible object has at most one pivotal structure".
- C02 (three targets of §1.3 without locators) — repaired: [EGNO] Exercise 9.2.5, [DGNO] Lemma 3.31(i)–(ii), [DGNO] §3.3.4 pairing (47) with [EGNO] (8.96), and [EGNO] Exercise 4.7.16 now stand at the four claims.
- C03 (description's conflicts incomplete) — repaired for #6762 and #6845; the repair of C01 made a new conflict with #6418, which is C01 above.
- N01 (module docstring names two blocks) — not repaired: `Suggested.lean` is unchanged; written again as N01.
- N02 (Lean names absent from the README) — not repaired; written again as N02.

## Verified sound

The diff changes no statement; the rows are for the statements the new locators are attached to and for the new overview clause.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.3 half-braidings on the unit, now cited to EGNO Ex. 9.2.5 (invertible subobjects of `I(𝟙)` ≅ `Aut_⊗(id_C)`) | `Vec(C₂)`; `Vec(S₃)` | `C₂`: `I(𝟙) = 𝟙 ⊕ e`, 2 invertible summands; `\|Hom(C₂,kˣ)\| = 2`; kernel of `Inv Z → Inv C` is 4/2 = 2. `S₃`: `I(𝟙) = 𝟙 ⊕ sgn ⊕ 2·std`, 2 invertible; `\|Hom(S₃,kˣ)\| = 2`; `Inv Z` = (centre 1)×(2 characters) = 2, all over `𝟙` | README's form and the exercise's agree; the parenthesis says how they differ | none |
| 1.3 double braiding, now cited to DGNO Lemma 3.31(i)–(ii) and the proof of (iii) | semion; symmetric `Rep(C₂)` | semion: `α(s)_s = −1`, kernel trivial = transparent invertibles; `Rep(C₂)`: α ≡ 1, kernel of order 2 = all (transparent) | source read: (i) tensor automorphism, (ii) homomorphism, kernel = `C′` in the proof of (iii) | none |
| 1.3 perfect pairing, now cited to DGNO §3.3.4 (47) and EGNO (8.96) | toric code; `Rep(C₂)` | toric code: `Inv = U = C₂²`, pairing on (e,m) has sign matrix `[[1,−1],[−1,1]]`, as an `𝔽₂` form `[[0,1],[1,0]]`, det 1: perfect; `Rep(C₂)`: identically 1, not perfect | both displays read: the pairing `O(C_pt) × U_C → kˣ`, perfect for nondegenerate `C` | none |
| 1.3 torsor of pivotal structures, now cited to EGNO Ex. 4.7.16 | Ising; `Vec(C₃)` | Ising: `\|Aut_⊗\| = \|Hom(C₂,kˣ)\| = 2` structures, order-≤2 subgroup of size 2, both spherical; `Vec(C₃)`: 3 structures, order-≤2 subgroup trivial, 1 spherical | exercise read; it assumes a structure exists, the README says "empty or a torsor" as the pinned instance (`[Nonempty (PivotalCategory C)]`) does | none |
| Overview clause: nondegenerate, no nontrivial invertible ⇒ at most one pivotal structure, spherical | Fibonacci; Ising; `Rep(C₂)` | Fibonacci: `Inv` trivial ⇒ `Aut_⊗` trivial ⇒ ≤ 1, `s_j = id`; Ising fails the hypothesis (ψ) and has 2; `Rep(C₂)` fails nondegeneracy | equals §1.3's deduction, same hypotheses | none |

The rows for the untouched statements stand as in the previous review, of `e5ff183`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 | PivotalSpherical §6.1 | yes, on main | yes: squared norms / double-dual traces without a pivotal structure | Needs line unchanged |
| §1.3 | PivotalSpherical §6.7 | yes, on main | yes: `radfordIso C` and its monoidality | |
| §1.3 | PivotalSpherical §10.1 | yes, on main | yes: spherical-to-ribbon converse | |
| §1.3 | FiniteTensorAndExactModuleCategories §0.4 | yes, on main | yes: finite Deligne products and their simples | supplier already cited by §0.2 at the merge base; no supplier added |

- Source locators read against the text: 5 (DGNO Lemma 3.31 with its proof, DGNO lines 1279–1293; DGNO §3.3.4 and (47), lines 1272 and 1297; EGNO (8.96), line 12518; EGNO Exercise 9.2.5, line 14044; EGNO Exercise 4.7.16, line 4072). All in the seeded sample's §1.3; the other sampled sections are untouched since `e5ff183`.
- Library declarations opened at the pin: `TauCeti.PivotalCategory.instTorsor` (Monoidal/Pivotal/Torsor.lean), `TauCeti.monoidalAutCharacterEquiv` (Monoidal/Grading/Classification.lean).
- Cross-roadmap citations resolved: the 4 rows above, on main.
- Elaboration: `lake env lean` on `Suggested.lean` gives 18 `sorry` warnings and nothing else; the file is unchanged since `e5ff183`.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 139 roadmaps, 685 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD block)`. No supplier gap; no change outside the folder; `metadata.toml` has `core = true`; no layer or item of the README at the merge base removed or renumbered.
- Pull request text: three-way merges of both files with the heads of #6418, #6759, #6762, #6810, #6845 (C01); fingerprint report: 14 transitions, 0 classified (C02). Title and remaining sentences agree with the head.
- Overlap check: read PivotalSpherical (main), ConcreteFusionCategories, QuantumGroupModularData and this roadmap at #6418, #6762, #6845; nothing shared beyond what the previous review recorded (Radford isomorphism: PivotalSpherical §6.7; pivotal torsor: Tau Ceti; #6418's §4.6 is the pseudo-unitary case).
- Filed text: none found.

Source independence: changed passages only; 5 passages (the overview clause and the four locator parentheses) compared with 2 sources (DGNO §3.3.4; EGNO Exercises 4.7.16, 9.2.5 and (8.96)), none shared. Largest share of the locators: EGNO. Contents not compared: no layer added, removed or reordered.

Research link: §1.3 is the duality between invertible objects and the universal grading of a nondegenerate braided fusion category, Drinfeld–Gelaki–Nikshych–Ostrik (2010) Lemma 3.31 and Etingof–Gelaki–Nikshych–Ostrik (2015) Lemma 8.22.9, used in the structure theory of braided fusion categories (DGNO §3.3) and, with the Radford isomorphism, for pivotal structures of Galois conjugates such as Yang–Lee. Rests on the README and DGNO §3.3.

Scope: mainstream mathematics — §1.3's headline is Lemma 3.31(iii) of Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. (N.S.) 16 (2010), 1–119 (venue checked in the Crossref record), also Lemma 8.22.9 of Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys 205 (2015), where the pivotal deductions' inputs also appear. No cited author matches the pull request's author.

## Not verifiable

- nothing

## Source issues

- **Misprint** in DGNO at the proof of Lemma 3.31, printed p. 28: the source says "Lemma 3.27" gives `(C_pt)′ = C_ad`; it should be Corollary 3.27; affects nothing.
- **Misprint** in EGNO at the proof of Lemma 8.22.9: the source says "Lemma 8.22.8" gives `(C_pt)′ = C_ad`; it should be Corollary 8.22.8; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
