# Review of BorelEquivalenceRelations (pull request #10120 at 0ffdcfa)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `c076895`. Accepted: no finding, no small correction and no format note. The change rewrites six bullets of "Out of scope for this roadmap" so that each names the roadmap and sections that own the excluded result; every cited roadmap is on `main`, every cited section exists there and states the result the bullet attributes to it, and no target, `*Needs:*` line, layer or Lean declaration changes. One licence question stands for the human reviewers, as before.

## Previous findings

The previous report had no finding, no small correction and no format note; there is nothing to repair.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| Bullet 1: Glimm–Effros for Borel `E` on Polish `X` is GlimmEffros §§4.1, 5.1 | `E` = equality; `E = eZero`; notation against README 5.4 | §4.1: `IsSmooth ↔ ¬∃` continuous injective reduction of `eZero`; equality: smooth, no embedding; `eZero`: identity embeds. §5.1: `eZero.BorelReducible E`, the README's converse | pointer true |
| Bullet 2: Gandy–Harrington, recursive presentations, lightface classes, codes: HigherRecursionTheory Layer 1, §§5.4, 8.1 | each named object against a heading | Layer 1 "lightface pointclasses", §1.2 `Σ¹₁/Π¹₁/Δ¹₁`, §1.5 recursive presentations; §5.4 Borel codes; §8.1 the topology | pointer true |
| Bullet 3: coanalytic Silver and Baire property of analytic sets: HigherRecursionTheory §§8.3–8.4 | equality on Cantor space (closed, so coanalytic) | §8.4: `Countable (Quotient E) ∨ E.HasCantorAntichainOn univ`; equality: uncountable quotient, identity is the antichain. §8.3: analytic sets have the Baire property | pointer true |
| Bullet 4: Burgess: InvariantDescriptiveSetTheory §1.5 | equality on Cantor space; `E = ⊤`; empty space | §1.5: `#(Quotient E) ≤ ℵ₁ ∨` Cantor antichain; equality: second alternative; `⊤`: 1 ≤ ℵ₁; empty: 0 ≤ ℵ₁ | pointer true; "perfect antichain" agrees (README convention 6) |
| Bullets 5–6: countable Borel relations, hyperfiniteness, Polish group actions: InvariantDescriptiveSetTheory Layers 2–4; logic action: CountableStructureSpaces | layer titles; §1.2 of CountableStructureSpaces | Layer 2 "countable Borel equivalence relations", Layer 3 "hyperfiniteness", Layer 4 "Polish group actions" (§4.1 orbit relations); CountableStructureSpaces §1.2 "The logic action" | pointers true |
| Untouched passages on the same exclusions (5.4 closing paragraph; Coordination paragraph) | read against the new bullets | both still say the converse, effective theory, coanalytic Silver, Burgess, countable relations and group actions are not targets here | no contradiction |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Out of scope | GlimmEffros §§4.1, 5.1 | yes, on main | yes | scope pointer, not a need |
| Out of scope | HigherRecursionTheory Layer 1, §§5.4, 8.1 | yes, on main | yes | scope pointer |
| Out of scope | HigherRecursionTheory §§8.3–8.4 | yes, on main | yes | scope pointer |
| Out of scope | InvariantDescriptiveSetTheory §1.5 | yes, on main | yes | scope pointer |
| Out of scope | InvariantDescriptiveSetTheory Layers 2–3, Layer 4 | yes, on main | yes | scope pointer |
| Out of scope | CountableStructureSpaces (whole roadmap) | yes, on main and at this head | yes (§1.2) | scope pointer |

- Source locators checked against the text: 0 (no changed passage carries one; none of the 15 sampled targets lies in or is affected by the changed bullets, and the README flags no locator as unverified).
- Cross-roadmap citations resolved: 6 changed bullets, 9 section or layer references in 4 roadmaps, all found on main with the stated content; the four relative links resolve.
- Library declarations opened: none needed; the change names none. `Suggested.lean` is unchanged and its two elaborated types still match README 4.2 and 5.2.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against c07689552e85`.
- Elaboration of `Suggested.lean`: two `declaration uses sorry` warnings, nothing else.
- Record: 6 layers at the merge base, 6 at the head; no heading, item or declaration removed or renamed; no fingerprint changes. `metadata.toml` has `core = true`.
- Pull request text read against the head: "Only the scope sections change; no target, dependency or Lean file is touched" holds for this folder; the owner table agrees with the bullets. Nothing changes outside the five named folders.
- Filed text: none found.

Overlap check: read GlimmEffros, InvariantDescriptiveSetTheory, CountableModelCounting, CountableStructureSpaces, HigherRecursionTheory; nothing shared: each excluded result is owned by the roadmap the bullet names, and those roadmaps cite this one for Silver's theorem, reducibility and smoothness. One other open pull request touches this folder and merges cleanly with this one.

Source independence: changed passages only; 6 passages compared with 0 sources (they are pointers to other roadmaps and carry no source locator), none shared; largest share Miller's lecture notes and Harrington–Kechris–Louveau, 1 of 2 locators each; contents not compared, since no layer is added, removed or reordered.

Research link: The summits are Silver 1980 and Kechris–Solecki–Todorcevic 1999, by the classical route of Miller 2012; 5.2 and 5.4 are the smooth side and easy half of the Glimm–Effros dichotomy of Harrington–Kechris–Louveau 1990, completed in GlimmEffros. Rests on the README's references and the cited roadmaps.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Silver, Annals of Mathematical Logic 18 (1980); Kechris–Solecki–Todorcevic, Advances in Mathematics 141 (1999); Miller, Bulletin of Symbolic Logic 18 (2012); Kechris, Springer GTM 156 (1995). Venues as the README's reference list gives them, not opened at the publishers this round.

## Filed text

Filed text: none found.

## Not verifiable

- The sources in the README's reference list were not opened this round: no changed passage cites one.

## Source issues

- none

## For the human reviewers

- **Licence.** Unchanged by this pull request: the only locator for 4.2 is B. D. Miller's lecture notes, an unpublished draft on the author's own page; the statement is Souslin's classical theorem.
