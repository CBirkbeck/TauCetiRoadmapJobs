# Review of GarsideTheory (pull request #7219 at 9aa30ab)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous accepted review, and the title and description accurately describe its addition and its relationship to the other two roadmaps. There are no findings or small corrections; one wording note remains, without blocking acceptance. The deferred metadata point stands, and no new question requires a human decision.

## N01 — The opening describes bounded factorisations instead of bounded lengths

In `TauCetiRoadmap/GarsideTheory/README.md`, line 4, “of atoms in boundedly many ways” still obscures the definition in Conventions. “Every element is a product of atoms, with a bound on the number of factors” would express the intended condition.

## Deferred findings

- D01 — stands

## Previous findings

The review of `d9bb79a` had no R-numbered findings.

- N01 — not repaired: README line 4 still says “of atoms in boundedly many ways”; carried above.
- C03 — not repaired: deferred (D01).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Ore's theorem, §1.3, named in the description | Additive monoid ℕ² inside ℤ²; a = (3,0), b = (0,2) | a + b = b + a = (3,2); a − b = (3,−2); (3,−2) + b = a = (3,0) | Common multiple and fraction orientation agree | none |

The untouched statement rows stand as in the previous review, of `d9bb79a`.

- Change verified: 0 folder lines since `d9bb79a`; against main, this is a new roadmap, with six layers and 34 declarations added, none removed.
- Description checked against the layer headings, §1.3, §§6.3–6.4 and ownership: no omitted removal, renumbering or supplier change for this folder; no roadmap-summary block is present.
- Handoffs resolved: GeometricTopology §4.12 and its supplier contract cite GarsideTheory §§3.2, 3.3, 6.1–6.3; LinearityOfBraidAndArtinGroups' supplier contract cites §§3.2, 5.1–5.3, 6.1, 6.3–6.4.
- Supplier citations reopened on main: RootSystems §§3.4 and 3.5 state the parabolic product decomposition and finite-type classification used by §6.4.
- All worker automatic checks passed, including the supplier-gap check; independently rerun targeted build and direct Lean elaboration passed with 24 `sorry` warnings only.
- Independently rerun dependency and section checks passed; exact output below. No automatic check was set aside.
- Source locators newly checked: 0; no locator or sampled statement changed. Outside-folder diff is empty after excluding the three authorised folders and fingerprint record; this folder has no fingerprint transition.
- Filed text: none found.

```text
depcheck: 68 roadmaps, 247 edges, 0 problem(s)
sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: the previous audit of RightAngledArtinGroups, SoergelBimodules and RootSystems stands; RootSystems owns the finite Coxeter classification and parabolic products. No new ownership claim is introduced, and the current overlap report lists no conflicting change or dropped cited id.

Source independence: changed passages only; 0 changed roadmap passages, 0 source comparisons required. The previous largest share remains Dehornoy 2002, 33 of 71 citation groups. No layer was added, removed or reordered since `d9bb79a`; the arrangement comparison stands.

Research link: Layers 5–6 are the Brieskorn–Saito and Deligne (1972) Garside structure that Paris (2002, §5) combines with Crisp's lcm-respecting homomorphisms to embed Artin monoids in their groups; Layer 3 is the conjugacy theory of Elrifai–Morton (1994) and Gebhardt–González-Meneses (2010); LinearityOfBraidAndArtinGroups consumes Layers 3, 5, 6. Rests on the README and Paris 2002 §5 (read).

Scope: mainstream mathematics — Dehornoy (Ann. Sci. ÉNS 35, 2002), Paris (Comment. Math. Helv. 77, 2002), Brieskorn–Saito and Deligne (Invent. Math. 17, 1972), Michel (J. Algebra 215, 1999), Godelle (Algebr. Geom. Topol. 2, 2002); Godelle read from its running head, Michel by its Elsevier DOI, the others as their arXiv texts and the README give them. No cited author matches the pull request's author.

## Not verifiable

- The previous review's unread locators in *Foundations of Garside Theory* (Corollary IX.1.39) and Michel (1999, Corollary 3.2 and Lemma 3.3) remain unchecked; no source access was retried for unchanged text.

## Source issues

- none

## For the human reviewers

- none
