# Review of DefectOfValuedFields (pull request #5442 at ca148cb)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 48 changed lines since `eb02585`. I checked the following: the three Checks that move (two into §5.6, one into §5.4), recomputed; the shortened or extended *Needs:* lines of §§2.3, 3.3, 5.2, 5.3 and 5.6 and Layer 3's Dependencies, checked against the routes they serve; the supplier citations of those sections; the §5.3 locators of the seeded sample; and the description. The three cycles among this README's sections ({2.2, 2.3}, {3.3, 5.1, 5.2, 5.6}, {5.3, 5.4}) are gone with no new one, and §2.3's routes use nothing of §2.2. Accepted with no findings: two small corrections (the Check moved into §5.4 repeats that section's first bullet; the description does not say that §5.6's *Needs:* gains AxKochenErshov §3.5) and two format notes, one on untouched text carried over from the previous review. Nothing is left for a human to decide.

## C01 — The Check moved into §5.4 repeats the first bullet of §5.4, so it tests nothing there

The new last Check of §5.4 (lines 1001–1002) says that a nontrivially valued `K` without Artin–Schreier extensions is dense in its perfect hull and that `K̂` is perfect, citing K10a Theorem 1.11. The first bullet of the same section (lines 959–961) states exactly this, citing the same theorem. In §5.3 the Check linked that section's corollary to Theorem 1.11. In §5.4 it is a second copy of the bullet, and a reader looking for what it tests finds nothing.

You could drop it, or you could turn it into the route of the first bullet, which is how K10a proves Theorem 1.11 (§4.3, Corollary 4.9 and the proof after it). Such a `K` has `p`-divisible value group and perfect residue field, so every purely inseparable extension of `K`, and of `K̂`, is immediate. §5.3 (Corollary 4.7) puts these extensions inside the completion, and the first assertion of the bullet (Lemma 4.8) passes the hypothesis from `K` to `K̂`.

## C02 — The description does not say that §5.6's *Needs:* gains AxKochenErshov §3.5, nor that the Check moved into §5.4 was reworded

The description accounts for every *Needs:* line of this folder that the change shortens ("The *Needs:* of 3.3, 5.2 and 5.3 and Layer 3's Dependencies lose the entries …"). It does not mention the one line it extends: §5.6's *Needs:* (line 1042) now ends "AxKochenErshov §3.5 (for the Checks)". That is the supplier citation that left §3.3 with its Check. The description also says the moved Checks keep their text ("text unchanged"), but the one moved into §5.4 now reads "from §5.3 and §5.4" where it read "from this section and §5.4". You could add one sentence: "§5.6's *Needs:* gains AxKochenErshov §3.5 (for the Checks), which §3.3's loses; the Check moved from 5.3 names §5.3 where it said 'this section'."

## N01 — The Checks moved into §5.6 keep references written for their old place

Under "Checks for §3.3." (line 1053), "the second assertion of the second bullet" now reads as if it meant a bullet of §5.6, and "§5.6, Checks" (lines 1056 and 1065) points at the section the Check now stands in. "Of §3.3's second bullet" and "the first Check of this section" would be unambiguous.

## N02 — Untouched text: README §1.5, Checks: both Checks have residual defect `1`, so they also pass for the wrong formula `d(W/V) = d(W′/V′)`

This note is carried over from the previous review, and the change does not touch §1.5. In the Checks of §1.5 (lines 384–386), `ℚ_p((t))` with `L = K(√t)` has `d = d′ = d̄ = 1`, and composing with a trivial `V̄` also has `d̄ = 1`. A Check that separates the product formula from `d = d′`: take `k = 𝔽_p(t, sᵖ)ʰ` (`t`-adic), `K = k((π))` with the composite valuation and `L = K(s)`. Then `e′ = 1`, `f′ = p` and `d′ = 1`, while `d̄ = p` and `d = p = 1·p`.

## Previous findings

The previous review had no findings. Its one format note is N02 above and is not repaired: the two Checks of §1.5 stand as before (lines 384–386), in text this change does not affect.

## Verified sound

| Statement | Instances tried | README side | Computed / source side | Result | Change |
|---|---|---|---|---|---|
| §2.3 *Needs:* without §2.2 | the six bullets' routes; composition of `V₁` with `V̄` | composition: count prolongations, `e = e₁·ē`; tame lifting: §1.3 | `Σ_W e·f = Σ_{W₁} e₁·Σ_{W̄} ē·f̄ = Σ_{W₁} e₁·f₁ = [L : K]`, no henselization; tame lifting is §1.3's corollary with §1.2 | holds | none |
| §2.2 Check after the change | `ℚ` at `p`, its `Kʰ` | `Kʰ` defectless (§2.3) | `Kʰ` has a characteristic-`0` DVR (henselization immediate): the DVR bullet of §2.3, which needs no §2.2 | holds; edge §2.2 → §2.3 one-way | none |
| Section cycles of the README | every `*Needs:*` line parsed, ranges expanded | base: {2.2, 2.3}, {3.3, 5.1, 5.2, 5.6}, {5.3, 5.4} | head: none; §5.4 → §8.2 (Checks only) does not return | holds | none |
| Check for §3.3 (§5.6, line 1053) | `p = 2`, `ℓ = 3`; control `z = ϑ + c`, `c ∈ V` | `v(y − z) = 1/ℓ > 0⁻`; `[K(z) : K] = pℓ`; not immediate | 6 conjugates `ϑ + i + ζʲt^{1/3}` distinct (differences have value `0` or `1/3`); `1/3 ∉ ℤ[1/2]`; control `v(c) ≥ 0 > 0⁻` | holds | N01 (wording) |
| Check for §5.2 (§5.6, line 1064) | perfect hull of `k(t)`, `ϑᵖ − ϑ = 1/t` | `v(ϑ − K)` = negative part of `ℤ[1/p]`, below `H = 0` | `v(ϑ − cₙ) = −1/p^{n+1}`; `γ` in `(−1/pⁿ, −1/p^{n+1})` attained by `cₙ + d`, `v(d) = γ`; positive part disjoint | holds | none |
| §5.6 Check the moved ones rely on | `n = 1, 2` | `(ϑ − cₙ)ᵖ − (ϑ − cₙ) = t^{−1/pⁿ}` | `1/t − Σ_{i≤n} t^{−1/p^{i−1}} + Σ_{i≤n} t^{−1/pⁱ} = t^{−1/pⁿ}`; value divided by `p` | holds | none |
| Check moved into §5.4 (line 1001) | against §5.4 bullet 1 and K10a Theorem 1.11 | dense in perfect hull, `K̂` perfect | K10a line 268 states this; §5.4 lines 959–961 state it too | true, duplicate | C01 |
| §5.3, K10a Prop. 4.4 and Thm 4.6 (sample) | `η ∈ K̂` (the Check); general `b ∈ Kˣ` | `(p − 1)v(b) + v(η) > pε` ⟺ `ϑ ∼_K η/b`; `v(ϑ) = v(η) − v(b)` | K10a (4.3), lines 1189–1204; Thm 4.6(b), line 1318; for `η ∈ K̂`, `ε` lies above `Γ̃_K`: no `b` | holds | none |
| §5.3, Cor. 4.7 with KR23 Prop. 1.14(2) (sample) | field of characteristic `p` | no dependent defect ⟺ immediate purely inseparable extensions lie in `K̂` | K10a line 1396 (⟹); KR23 lines 399–402 (⟺); converse step: K10a §4.2 opening, line 1285 | holds | none |
| §5.3, K10a Prop. 4.5 (sample) | independent `L/K`, `ζ ∈ L ∖ K` | no purely inseparable `η` with `ζ ∼_K η`; equality of distances | K10a lines 1260–1264, (4.8) | holds | none |
| §1.5 product formula | `k = 𝔽_p(t, sᵖ)ʰ`, `K = k((π))`, `L = K(s)` | `d = d′·d̄` | `e′ = 1`, `f′ = p`, `d′ = 1`; `ē = f̄ = 1`, `d̄ = p`; `d = p`, while `d = d′` gives `1` | holds; Checks too weak | N02 |
| AxKochenErshov §3.5 Check, now cited by §5.6 | perfect hull of `k(t)`, `Xᵖ − X − 1/t` | `K(y)/K` immediate | AxKochenErshov §3.5, Checks: immediate, degree `p`, unique prolongation | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | AxKochenErshov Conventions | yes, on main | yes: finitely ramified means mixed characteristic with finitely many values in `[|p|, 1)` | citation unchanged |
| §2.3 | AxKochenErshov §2.3 | yes | yes: maximal fields, pseudolimit criterion, algebraically maximal fields henselian, Hahn fields maximal | |
| §2.3 | LocalFieldsRamificationPartII §3.5 | yes (bold label 3.5) | yes: `Kᵗ ⊗_K K_w ≅ Kᵃ` for henselian `K` and maximal purely wild `K_w` | |
| §2.3 | LocalFieldsRamificationPartII §5.1 | yes | yes: composite `V ∘ R`, exact sequence of value groups, residue field of the composite | composition route |
| §2.3 | PadicallyClosedFields §0.3 | yes | yes: `[L : K] = [Γ_L : Γ_K]·[k_L : k_K]` over a henselian `p`-valued `K` | comparison only |
| §3.3 | AxKochenErshov §2.1 | yes | yes: pseudo-Cauchy sequences and pseudolimits | |
| §3.3 | AxKochenErshov §2.2 | yes | yes: Kaplansky's theorems of both types | |
| §3.3 | AxKochenErshov §2.3 | yes | yes: algebraically maximal fields | |
| §5.4 | AxKochenErshov §2.3 | yes | yes: every valued field has an immediate maximal extension; algebraically maximal fields | citation unchanged; the section gains a moved Check |
| §5.4 | LocalFieldsRamificationPartII §5.1 | yes | yes: composite `V ∘ R` and, for `U ⊆ V`, the coarsening `V = U.ofPrime P`, for "every coarsening `w` of `V`" | citation unchanged |
| §5.4 | LocalFieldsRamificationPartII §2.8 (Checks) | yes | yes: `Lʰ = L·Kʰ`; with `L` the perfect hull of `k(t)`, this gives the perfect hull of `k(t)ʰ` | citation unchanged |
| §5.6 | AxKochenErshov §3.5 (Checks) | yes | yes: a root of `Xᵖ − X − 1/t` over the perfect hull of `k(t)` gives an immediate extension of degree `p` with a unique prolongation | moved here from §3.3 |

- Source locators checked against the text: 8 (K10a Theorem 1.11, Propositions 4.4 and 4.5, Theorem 4.6, Corollary 4.7, Lemma 4.8, opening of §4.2; KR23 Proposition 1.14(2)). Of the seeded sample only §5.3 falls in the changed passages. The README flags no locator as unverified.
- Record: the README at `eb02585` and at the head have the same 11 layers and the same section ids and headings. No item is removed: three Checks move with their wording, and one parenthesis is adapted.
- Library declarations: the change names none. The one name the citation resolver listed, `IsDefectlessField.isAlgebraicallyMaximal`, is declared in `Suggested.lean`.
- Cross-roadmap citations resolved on main: 12 (table above). No roadmap, on main or at an open head, cites a Check that this change moves.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`. Nothing changes outside the nine roadmap folders this pull request names.
- Elaboration of `Suggested.lean` (unchanged since `eb02585`): 15 `sorry` warnings and nothing else.
- Overlaps: one other open pull request changes this roadmap (a metadata change), and it merges cleanly with this one. No id cited here is dropped elsewhere, and this change drops none.
- Downstream-use check: not part of a review of a change; no headline statement or `Suggested.lean` declaration changes.

Overlap check: read LocalFieldsRamificationPartII, AxKochenErshov and PadicallyClosedFields (on main) and LocalUniformization (open). The change touches no shared object. LocalFieldsRamificationPartII owns henselization, tame fields, composite valuations and the Kuhlmann–Pank–Roquette splitting. AxKochenErshov owns pseudo-Cauchy sequences and maximal and algebraically maximal fields. PadicallyClosedFields §0.3 owns the degree formula of `p`-valued fields, which this roadmap compares with. LocalUniformization imports defectless fields and §§2.1, 2.3, 8.1 and 8.4 from this roadmap and owns none of them. LogicAndDefinabilityInNumberTheoryPartII was not re-read, since the change touches nothing it could share.

Source independence: changed passages only; 5 passages compared with 2 sources (§5.3 against K10a Propositions 4.4–4.5, Theorem 4.6, Corollary 4.7 and the opening of §4.2, and against KR23 Proposition 1.14(2); the Check moved into §5.4 against K10a Theorem 1.11). The Checks moved into §5.6 cite no source. Nothing is shared beyond the five words "dense in its perfect hull" of a twelve-word statement. Largest share: K10a, 74 of 300 source mentions. The change adds, removes and reorders no layer, so the contents were not compared again.

Research link: the defectless fields, stability theorem and inertial generation (Layers 2 and 8) and henselian rationality (Layer 9) are the valuation-theoretic input of Knaf–Kuhlmann's local uniformization (2005, 2009). Layers 5 and 7 are the classification of prime-degree defect extensions used for deeply ramified fields (Kuhlmann–Rzepka 2023, Proposition 1.14). This line rests on the README's summary and KR23 §1.

## Not verifiable

- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 and KV14 are settled as uncertified and no text is held. None is cited in the changed passages.
- The description's counts for the whole repository (142 cycle groups on main, 131 with the change) were not recomputed; only this README's groups were.

Automatic checks set aside as false positives: the citation resolver's one lead, the name of the §2.4 theorem that a henselian defectless field is algebraically maximal. It is declared in this roadmap's own `Suggested.lean`, but the resolver looked for it only in the pinned libraries.

## Source issues

- none

## For the human reviewers

- none
