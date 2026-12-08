# Review of KanQuillen (pull request #4663 at dbed3a0)
Folder: `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 82 lines changed since `1249604`, and the one finding of the previous review (Quillen's Theorem A has an owner on main) is repaired by a Scope bullet that states both forms correctly and says how each gives the other. The three small corrections and two format notes of that review are applied, and the rewritten §3.1.5, §3.5.3 and §4.4.4 are true as stated. One small correction and one format note remain, neither blocking; the five points for the human reviewers stand.

## C01 — "Downstream consumers" now records the use of §6.1.1 by Part EnrichedHomotopyTheory but not the same use by Part MonoidalModelCategories

The sentence added at this head reads "Part EnrichedHomotopyTheory uses §1.3.2, §1.4.3 and §2.3.2, and §6.1.1 in Scope and ownership", while the sentence before it lists §1.2.1, §1.2.2, §1.3.2, §1.4.3, §2.3.2 and §3.3.2 for Part MonoidalModelCategories. At its open head, `TauCetiRoadmap/ModelCategoryTheory/MonoidalModelCategories/README.md` cites "Part KanQuillen §6.1.1" in its Scope and ownership in the same way (the two Kan–Quillen structures are the same, so one proof serves both). Add ", and §6.1.1 in Scope and ownership" to the first sentence as well, so that the list of consumers of §6.1.1 is complete.

## N01 — The *Needs:* line of §3.5.3 omits §1.3.1

The proof route ends with "the simplicial replacement is the product of `K` with the nerve of `j ↓ J`"; that its projection to `K` is a weak homotopy equivalence uses the stability of weak homotopy equivalences under finite products (§1.3.1), which the line does not list.

## Questions for the author

- Are the cocycle classification of §5.3.3 and the mapping complex of §5.3.7 in May §23, or in §24 (the section on `K(π, n)` and cohomology)? I could not read May: no legal copy was found. (Carried from the previous review; the change does not bear on it.)

## Previous findings

- R01 — repaired: "StableHomotopyKTheory §2.31 plans Quillen's Theorem A for classifying spaces, `quillenTheoremA` … §3.5.2 is the simplicial form … The two forms are equivalent: by §6.1.1 …"; §3.5.2 points to it. Checked against §2.31 and §2.26 on main.
- C01 (description) — repaired: "with no topological input outside its last layer, which compares it with geometric realization"; the description names GeneralizedCohomology §G2.1 and the Tau Ceti files not yet at the pin.
- C02 (side of the action in §3.1.5) — repaired: "the right action of `π 1 B b` on `π₀` of the fiber, by transport along loops: transport along a loop `γ` and then along a loop `δ` is the action of `[γ] · [δ]`".
- C03 (unused hypothesis of §4.4.4) — repaired: "an augmented simplicial object in simplicial sets whose matching maps … are Kan fibrations that are surjective on `π₀`"; the route now proves vertex surjectivity over any base.
- N01 (pin hash in the text) — repaired: "At the pin" and "Not yet at the pin, on Tau Ceti `main`"; no hash remains in the README, the Lean file or the family index.
- N02 (two *Needs:* lines) — repaired: §1.4.3 lists Part CylinderModelStructures §1.2.3, and §3.2.3 lists §3.2.1.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §3.1.5, right action | product of the Conventions (`[p] · [q]` is `p` first); a non-commuting pair `γ`, `δ` | `(x·[γ])·[δ]` = transport along `γ` then `δ` = `x·([γ]·[δ])`; a left action would need `[δ]·[γ]`, Kerodon's product | right action, consistent with the Conventions |
| §3.5.3, new statement | `J` a point; `J = BG`, `F` constant at a point; `F = J(j, −) · K` | point: diagonal `F`, map to `colim F` the identity; `BG`: diagonal is the nerve of `G`, `colim` a point, `F` not projectively cofibrant for `G ≠ 1`; representable: `K ×` nerve of `j ↓ J` | true; the cofibrancy hypothesis is needed |
| §3.5.3, route | Part ModelCategories §6.2.2 at its head; coproduct of weak equivalences | §6.2.2: `Lcolim F ≅ L(colim F′)` for a projectively cofibrant `F′ ⟶ F`; `Fun(⨿ X_i, Z) = ∏ Fun(X_i, Z)`, `π₀` of a product of Kan complexes is the product | closes; N01 |
| §4.4.4, without "Kan complexes" | `U_•` constant at `X = Λ[2, 1]` (not Kan); `X = ∅`; a vertex of the base outside the image's vertices | matching maps identities, diagonal `X ⟶ X` the identity; `∅ ⟶ ∅`; lift of a zigzag by `Λ[1, 0]`, `Λ[1, 1]` reaches the vertex | true over any base |
| §3.5.2 and the Scope bullet | StableHomotopyKTheory §2.31, §2.26 and `quillenTheoremA` on main | §2.31: every `B(F↓d)` contractible ⇒ `BF` a homotopy equivalence, with the dual; §2.26: realization of `⊔ X(c₀)` over chains; CW Whitehead gives both directions with §6.1.1 | bullet accurate; one owner per form |
| *Needs:* of §1.4.3 and §3.2.3 | Part CylinderModelStructures §1.2.3 at its head; §3.2.1 | §1.2.3: the smallest class of anodyne extensions containing a set, as the route uses; §3.2.1 defines π-isomorphisms | both lines now complete |

The rows for the statements the change does not touch stand as in the previous review, of `1249604`.

- Source locators: no new locator was added; §3.1.5 keeps Kerodon, Variant 3.2.5.5 and Thm 3.2.6.1, and §4.4.4 keeps HTT, Lemma 6.5.3.11 and Rem. 6.5.4.7, all read in the previous review. Of the seeded sample, §1.4, §3.1 and §3.5 fall in changed passages and were checked there.
- Library: the pins are Tau Ceti `2fd255d` and Mathlib `1b1ccf4`, as the description says; the nine file names of the list "Not yet at the pin" in the README agree with the nine the description lists.
- Cross-roadmap citations resolved: StableHomotopyKTheory §2.26, §2.31 (main); Part ModelCategories §3.1.4, §3.2.5, §3.2.6, §6.1.3, §6.2.2; Part CylinderModelStructures §1.2.3; the citations of §6.1.1 by Parts CylinderModelStructures, MonoidalModelCategories and EnrichedHomotopyTheory at their open heads.
- Dependency check output: `CYCLE through open pull requests: KanQuillen (#4663) cites CylinderModelStructures; CylinderModelStructures (#4662) cites ModelCategories; EnrichedLocalization (#2269) cites KanQuillen`; `CYCLE through open pull requests: KanQuillen (#4663) cites ModelCategories; EnrichedLocalization (#2269) cites KanQuillen`; `CYCLE through open pull requests: KanQuillen (#4663) cites ReedyCategories; ReedyCategories (#4661) cites ModelCategories; EnrichedLocalization (#2269) cites KanQuillen`; `depcheck: 48 roadmaps, 177 edges, 3 problem(s)`. No UPWARD line.
- Elaboration of `Suggested.lean` at this head: nine `sorry` warnings (lines 74, 83, 89, 95, 102, 109, 116, 125, 135), nothing else. The change to the file is in its module docstring only; no statement changed, so the elaborated types and the one-tactic probe of the previous review stand.
- Against its base the pull request changes this folder and 11 lines of the family index only; the family index did not change since `1249604`.
- Pull request text read against this head: no sentence contradicted; the new Scope bullet adds no supplier (StableHomotopyKTheory is named for ownership, not consumed).

Overlap check: read CylinderModelStructures, MonoidalModelCategories and EnrichedHomotopyTheory (open, this series), SimplicialCategories (open, #2269), StableHomotopyKTheory and GeneralizedCohomology (main); shared: the Kan–Quillen model structure, owned on main by GeneralizedCohomology §G2.1 and compared in §6.1.1; Quillen's Theorem A, whose form for classifying spaces is owned on main by StableHomotopyKTheory §2.31 and whose simplicial form is §3.5.2 here, with the equivalence stated in Scope; the folder itself, also added by #2269, which the description says this series supersedes.

Source independence: changed passages only; 5 passages compared (the rewritten §3.1.5, §3.5.3 with its route, the route of §4.4.4, the Scope bullet, the docstring) with StableHomotopyKTheory §2.26 and §2.31 on main and with the previous review's readings of Kerodon and HTT, none shared; largest share Kerodon, about 50 of about 98 locators; no layer was added, removed or reordered, so the arrangement stands as compared before: independent. May, Goerss–Jardine, Hirschhorn, Bousfield–Kan and Quillen could not be read.

Research link: Layers 1–2 are Quillen's model structure on simplicial sets (1967) by the route of Cisinski (2019, §3.1) through Kan's `Ex^∞`; §3.5.2 is Theorem A of Quillen (1973); §4.4 is the case of spaces of Lurie, *Higher Topos Theory* (2009), Lemmas 6.5.3.10–6.5.3.11. Rests on the README's References and the texts read.

## Not verifiable

- Bousfield–Kan, XII.5.2 and Hirschhorn, §18.9, for the restated §3.5.3: no legal copy; the new statement was checked by its own proof route.
- May, §8 and §23; Goerss–Jardine, §VI.2; Quillen, Theorem A: as in the previous review, cited by locator.

Automatic checks set aside as false positives: the three reported cycles through open pull requests, which arise only because the older pull request that this series is to supersede carries its own copies of the KanQuillen and ModelCategories folders (the stack itself is linear); one Tau Ceti name of the supplier contracts (the lemma that homotopy equivalences are weak homotopy equivalences, on Tau Ceti `main`) read as a name this roadmap's Lean file should declare.

## Source issues

- none

## For the human reviewers

- **Scope.** GeneralizedCohomology §2.1 (G2.1) on main and §1.2.1 here each construct the Kan–Quillen model structure, by different routes; §6.1.1 proves them equal. Which roadmap keeps the construction is undecided.
- **Scope.** Pull request #2269 also adds `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`; the description says this series "will eventually supersede #2269". One of the two must be closed or rebased.
- **Not tested.** Twenty-two Tau Ceti declarations of the supplier contracts are not at the pinned revision `2fd255d`; the previous review found them at Tau Ceti `7949594`. Until the pin moves, `Suggested.lean` restates `IsWeakHomotopyEquivalence`.
- **Licence.** Kerodon was read from a cached copy of kerodon.net, a host in no licence class of the sources service; Cisinski's book from the author's page, whose cover sheet forbids redistribution.
- **Not tested.** May, Goerss–Jardine, Hirschhorn, Bousfield–Kan and Quillen (1973) were not read; six targets of Layer 5 and §3.5.1–§3.5.3 rest on them by locator.
