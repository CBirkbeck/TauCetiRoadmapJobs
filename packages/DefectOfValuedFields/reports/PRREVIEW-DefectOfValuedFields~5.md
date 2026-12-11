# Review of DefectOfValuedFields (pull request #5442 at ca148cb)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 48 changed lines since `eb02585`. Checked: the three Checks that move (two into §5.6, one into §5.4), recomputed; the *Needs:* lines of §§2.3, 3.3, 5.2, 5.3 and 5.6 and Layer 3's Dependencies against the routes they serve; the supplier citations of those sections; the source locators of §§3.3 and 5.6, the two sections of the seeded sample the change touches; and the description. Accepted with no findings: two small corrections (the Check moved into §5.4 repeats that section's first bullet; the description omits the one *Needs:* line the change extends) and two format notes, one on untouched text. This head is the one the previous review read, so its four remarks stand as they were. Nothing is left for a human to decide.

## C01 — The Check moved into §5.4 repeats the first bullet of §5.4, so it tests nothing there

The last Check of §5.4 (lines 1001–1002) says that a nontrivially valued `K` without Artin–Schreier extensions is dense in its perfect hull and that `K̂` is perfect, citing K10a Theorem 1.11. The first bullet of the same section (lines 958–961) states exactly this with the same locator. In §5.3 the Check tied that section's corollary to Theorem 1.11; in §5.4 a reader looking for what it tests finds a second copy of the bullet.

It could be dropped, or turned into the route of the first bullet, which is how K10a proves Theorem 1.11 (after Corollary 4.9): such a `K` has `p`-divisible value group and perfect residue field, so every purely inseparable extension of `K`, and of `K̂`, is immediate; §5.3 puts those extensions inside the completion, and the first assertion of the bullet (Lemma 4.8) carries the hypothesis from `K` to `K̂`.

## C02 — The description does not say that §5.6's *Needs:* gains AxKochenErshov §3.5, and one moved Check is reworded

The description lists every *Needs:* line of this folder that the change shortens ("The *Needs:* of 3.3, 5.2 and 5.3 and Layer 3's Dependencies lose the entries …") but not the one it extends: §5.6's *Needs:* (line 1042) now carries "AxKochenErshov §3.5 (for the Checks)", the supplier citation that left §3.3 with its Check. It also says the moved Checks keep their text ("text unchanged"), while the one moved into §5.4 reads "from §5.3 and §5.4" where it read "from this section and §5.4". One sentence would do: "§5.6's *Needs:* gains AxKochenErshov §3.5 (for the Checks), which §3.3's loses; the Check moved from 5.3 names §5.3 where it said 'this section'."

## N01 — The Checks moved into §5.6 keep references written for their old place

Under "Checks for §3.3." (line 1053), "the second assertion of the second bullet" can be read as a bullet of §5.6, and "§5.6, Checks" (lines 1056 and 1065) points at the section the Check now stands in. "Of §3.3's second bullet" and "the second Check of this section" would be unambiguous.

## N02 — Untouched text: README §1.5, Checks: both Checks have residual defect `1`, so they also pass for the wrong formula `d(W/V) = d(W′/V′)`

In the Checks of §1.5 (lines 384–386), `ℚ_p((t))` with `L = K(√t)` has `d = d′ = d̄ = 1`, and composing with a trivial `V̄` also has `d̄ = 1`. A Check that separates the product formula from `d = d′`: `k = 𝔽_p(t, sᵖ)ʰ` (`t`-adic), `K = k((π))` with the composite valuation, `L = K(s)`. Then `e′ = 1`, `f′ = p`, `d′ = 1`, while `ē = f̄ = 1`, `d̄ = p`, and `d = p = 1·p`. The change does not touch §1.5; this is for a separate pull request.

## Previous findings

The previous review had no findings. Its two small corrections and two format notes are C01, C02, N01 and N02 above; none is repaired, since the head is unchanged: lines 1001–1002, the description, lines 1053–1065 and lines 384–386 read as before.

## Verified sound

| Statement | Instances tried | README side | Computed / source side | Result | Change |
|---|---|---|---|---|---|
| §2.3 *Needs:* without §2.2 | routes of the six bullets; tame lifting for infinite `N ⊆ Kᵗ` | tame lifting: §1.3 and the splitting `Kᵃ = Kᵗ·P` | `F′/N` descends to `F/N₀`, `N₀/K` finite tame; `d(F/K) = d(F/N₀)·d(N₀/K)` by §1.2; no henselization criterion, `K` henselian | holds | none |
| §2.2 → §2.3 one-way | `ℚ` at `p` | §2.2's Check cites §2.3 | DVR bullet of §2.3 uses Mathlib's `Σ e·f` formula and §0.2 only; §2.3's text names §2.2 nowhere | holds | none |
| Check for §3.3 (in §5.6) | `p = 2`, `ℓ = 3`; control `z = ϑ + c`, `c ∈ V` | `v(y − z) = 1/ℓ > 0⁻`; `[K(z) : K] = pℓ`; not immediate | Galois group `ℤ/p × ℤ/ℓ`; `i + ζʲτ = i′ + ζʲ′τ` forces `i = i′`, `j = j′` as `τ ∉ k`; `1/3 ∉ ℤ[1/2]`; control `v(c) ≥ 0 > 0⁻` | holds | N01 |
| Check for §5.2 (in §5.6) | perfect hull of `k(t)`, `ϑᵖ − ϑ = 1/t` | `v(ϑ − K)` = negatives of `ℤ[1/p]`, below `H = 0` | initial segment of `Γ_K` containing `−1/p^{n+1}` for all `n`, all values `< 0` (§5.1): all negatives; no positive value | holds | none |
| §5.6 Check the moved ones use | `n = 1, 2`, general `n` | `(ϑ − cₙ)ᵖ − (ϑ − cₙ) = t^{−1/pⁿ}` | `1/t − Σ_{i=1}^{n} t^{−1/p^{i−1}} + Σ_{i=1}^{n} t^{−1/pⁱ}` telescopes to `t^{−1/pⁿ}`; value `−1/pⁿ ≤ 0`, so `v = −1/p^{n+1}` | holds | none |
| Check moved into §5.4 | against §5.4 bullet 1 and K10a Theorem 1.11 | dense in perfect hull, `K̂` perfect | K10a line 268 states it; proof at lines 1426–1440 via Corollary 4.9; bullet 1 says the same | true, duplicate | C01 |
| §3.3 bullets (sample) | K10a Thm 2.19, Cor. 2.20, Lemmas 2.21, 2.22, 2.24; KR23 Thm 2.7, Lemmas 2.2(2), 2.8, 2.9 | prime degree, unibranched; `y ∼_K z` with `K(y)/K` immediate; degree `< p` | K10a lines 747–860 (degree `p = char Kv`, unique prolongation; henselian or `y` purely inseparable); KR23 lines 498–549 | holds | none |
| §5.6 statements (sample) | KR23 §1, Thms 3.4, 3.5, Props 3.7, 3.8, 3.9 | `Σ_σ = −v(a − K) + v(σa − a)`; `Σ_E = v(p)/(p−1) − v(η − K)`; `dist E ≤ 0⁻` | KR23 (32), (34), (35), (37), (40), lines 914–1059; definition (3), lines 131–138 | holds | none |
| AxKochenErshov §3.5 Check, cited by §5.6 | perfect hull of `k(t)`, `Xᵖ − X − 1/t` | Artin–Schreier defect extension | supplier: immediate, degree `p`, unique prolongation; so `d = p` | holds | none |
| §1.5 product formula | `k = 𝔽_p(t, sᵖ)ʰ`, `K = k((π))`, `L = K(s)` | `d = d′·d̄` | `d′ = 1`, `d̄ = p`, `d = p`; `d = d′` would give `1`; README's two Checks have `d̄ = 1` | holds; Checks weak | N02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | AxKochenErshov Conventions | yes, on main | yes: finitely ramified = mixed characteristic with finitely many values in `[|p|, 1)` | unchanged citation |
| §2.3 | AxKochenErshov §2.3 | yes | yes: maximal fields, pseudolimit criterion, algebraically maximal fields henselian, Hahn fields maximal | |
| §2.3 | LocalFieldsRamificationPartII §3.5 | yes (bold label 3.5) | yes: `Kᵗ ⊗_K K_w ≅ Kᵃ` for henselian `K`, maximal purely wild `K_w` | |
| §2.3 | LocalFieldsRamificationPartII §5.1 | yes | yes: composite `V ∘ R` and the converse for `U ⊆ V` | |
| §2.3 | PadicallyClosedFields §0.3 | yes | yes: `d_L = i[Γ_L : Γ_K]·[k_L : k_K]·d_K` for finite extensions of `p`-valued fields | comparison only |
| §3.3 | AxKochenErshov §2.1 | yes | yes: pseudo-Cauchy sequences, pseudolimits | |
| §3.3 | AxKochenErshov §2.2 | yes | yes: Kaplansky's theorems | |
| §3.3 | AxKochenErshov §2.3 | yes | yes: algebraically maximal fields and their pseudolimit criterion | |
| §5.4 | AxKochenErshov §2.3 | yes | yes: every valued field has an immediate maximal extension | unchanged; section gains a Check |
| §5.4 | LocalFieldsRamificationPartII §5.1 | yes | yes: coarsenings `V = U.ofPrime P` | unchanged |
| §5.4 | LocalFieldsRamificationPartII §2.8 (Checks) | yes | yes: `Lʰ = L·Kʰ` | unchanged |
| §5.6 | AxKochenErshov §3.5 (Checks) | yes | yes: root of `Xᵖ − X − 1/t` over the perfect hull of `k(t)`: immediate, degree `p`, unique prolongation | moved here from §3.3 |

- Source locators checked against the text: 17 (K10a Theorems 1.11 and 2.19, Corollary 2.20, Lemmas 2.21–2.24, proof of Theorem 1.11; KR23 §1 definition, Lemma 2.2, Theorem 2.7, Lemmas 2.8, 2.9, Theorems 3.4, 3.5, Propositions 3.7, 3.8, 3.9). K11b Theorem 1.2, named in §3.3's last bullet, was not opened (untouched). The README flags no locator as unverified.
- Record: the README at `eb02585` and at the head have the same 97 headings and the same number of list items (243); three Checks move, none is removed.
- Library declarations: the change names none; `Suggested.lean` is unchanged since `eb02585`.
- Cross-roadmap citations resolved on main: 12 (table above). No roadmap on main cites a section of this roadmap among §§2.2, 2.3, 3.3, 5.2–5.4, 5.6 by its Checks.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`. Outside the nine roadmap folders the pull request names, nothing changes.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings, no other message.
- Overlaps: one other open pull request changes this roadmap (metadata) and merges cleanly; no id cited here is dropped elsewhere, and this change drops none.
- Downstream-use check: not part of a review of a change; no headline statement or declaration changes.

Overlap check: read AxKochenErshov, LocalFieldsRamificationPartII and PadicallyClosedFields (on main) at the sections the changed text cites; the change touches no shared object. AxKochenErshov owns pseudo-Cauchy sequences, maximal and algebraically maximal fields and the perfect-hull example; LocalFieldsRamificationPartII owns henselization, composite valuations and the Kuhlmann–Pank–Roquette splitting; PadicallyClosedFields §0.3 owns the degree formula of `p`-valued fields. LocalUniformization and LogicAndDefinabilityInNumberTheoryPartII (open) were not re-read: the change moves Checks and edits *Needs:* lines only.

Source independence: changed passages only; 6 passages compared with 2 sources (the Check moved into §5.4 against K10a Theorem 1.11 and its proof; the bullets of §3.3 against K10a Theorem 2.19, Lemmas 2.21, 2.22 and KR23 Lemmas 2.8, 2.9; §5.6 against KR23 Theorem 3.5 and Proposition 3.7). The two Checks moved into §5.6 cite no source. Nothing shared beyond "dense in its perfect hull" in a statement of a dozen words. Largest share K10a (as counted by the previous review, 74 of 300 source mentions; not recounted). No layer is added, removed or reordered, so the contents were not compared.

Research link: Layers 2 and 8 (defectless fields, generalized stability, inertial generation) and Layer 9 (henselian rationality) are the valuation-theoretic input of Knaf–Kuhlmann's local uniformization (2005, 2009); Layers 5 and 7 are the classification of prime-degree defect extensions used for deeply ramified fields (Kuhlmann–Rzepka 2023). Rests on the README's summary and KR23 §1.

## Not verifiable

- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 and KV14 are settled as uncertified, no text held; none is cited in the changed passages.
- The description's repository-wide counts (142 cycle groups on main, 131 with the change) were not recomputed.

Automatic checks set aside as false positives: the citation resolver's one lead, the name of §2.4's theorem that a henselian defectless field is algebraically maximal; it is declared in this roadmap's own `Suggested.lean`, and the resolver searched only the pinned libraries.

## Source issues

- none

## For the human reviewers

- none
