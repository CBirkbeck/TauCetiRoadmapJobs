# Review of StableReduction (pull request #7690 at 02752b8)
**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `adf8bb9`: one entry under `## Downstream consumers` naming ResolutionInPositiveCharacteristic as the user of §§2.5 and 2.9. Every clause of the entry was checked against that roadmap's README at this head and against §§2.5 and 2.9, and each holds; the pull request's title and description agree with the head for this folder. There are no findings; one small correction (on untouched text, for a separate pull request) and one format note remain, neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: §1.3 (lines 285 and 294) and §7.1 (lines 1180 and 1186) call two declarations Tau Ceti's that the pinned Tau Ceti does not have

This text is not the pull request's, so the repair belongs in a separate pull request. A reader who looks for either name finds nothing. §7.1 names `TauCeti.HasNodalReduction.exists_finrank_le_two_of_genus_eq_zero` in its text and on its *Needs:* line (and the supplier contracts repeat it at line 2169); the pinned Tau Ceti states the result as `TauCeti.HasNodalReduction.exists_finrank_le_two_and_iso_projectiveLine_of_genus_eq_zero`, in `AlgebraicGeometry/Curves/StableReduction/GenusZero.lean`, so renaming the citation is enough.

§1.3 cites `Scheme.exists_split_singularLocus` (also at line 2058); the pin has only the split-chart isomorphism `TauCeti.NodeAlgebra.splitSingularLocusIso`, in `AlgebraicGeometry/Curves/Node/Branches.lean`. Stating the splitting in prose as part of §1.3's target would remove the dangling name.

## N01 — Layer 2's Dependencies paragraph and the Tau Ceti list under `## Exact supplier contracts` do not mention the projective-morphism declarations §2.9 uses

These are `TauCeti.AlgebraicGeometry.IsProjective`, `AlgebraicGeometry.Scheme.IsProjectiveOver` and the Segre embedding `AlgebraicGeometry.Proj.isClosedImmersion_segre`. One clause in each list would keep the two lists complete.

## Previous findings

The previous report had no findings (no R01). Its other remarks at this head:

- C01 (downstream consumers do not name ResolutionInPositiveCharacteristic) — repaired: lines 1845–1851, "ResolutionInPositiveCharacteristic §§8.1, 8.2 and 9.1–9.4 consume §2.9 … §8.2 also uses the relative `Proj` of §2.5". The repair introduced no new problem.
- C02 (untouched names in §§1.3 and 7.1) — not repaired: the text is untouched; written again as C01, for a separate pull request.
- N01 (Layer 2 Dependencies and the Tau Ceti contract list) — not repaired: both lists are as they were; written again as N01.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Consumer entry: "§§8.1, 8.2 and 9.1–9.4 consume §2.9" | the *Needs:* lines of the consumer's 8.1, 8.2, 9.1, 9.2, 9.3, 9.4 | each names `StableReduction §2.9` (consumer README lines 635, 657, 694, 716, 748, 781); no other section of it does | true | none |
| "(a) for properness … (d) for the H-projectivity of its resolution" | consumer 8.1, route steps 1 and 4 | step 1: proper by (a) and (c); step 4: projective over k ⇒ H-projective by (c), then `Y → X` H-projective by (d), `X → Spec k` separated as (d) requires | true | none |
| "the closed immersion of (e) for its very ample sheaf" | consumer 8.2, statement and route step 3; `I = ∅` | 8.2 uses `(f, g) : X → S × Proj ℤ[x_i]` closed, `g*O(1)`; `I = ∅` gives `X = ∅`, as §2.9 (e) and its third Check say | true | none |
| "§8.2 also uses the relative `Proj` of §2.5, its base change with the twisting sheaves and its comparison over an affine base" | consumer 8.2 route step 1 against §2.5 | §2.5 states base change of `relativeProj A` "compatibly with the twisting sheaves" (Stacks 27.16.10) and "over an affine `S` it is Mathlib's `Proj` of `A(S)`"; 8.2 uses exactly these, for `S → Spec ℤ` | true | none |
| §2.9 (b), (c) as the entry describes them | `n = m = 1`; `Spec k` | Segre target `nm+n+m = 3`; (c) is the equivalence with `IsProjectiveOver R`, which for `R = k` is "projectivity over a field" | entry matches §2.9 | none |
| `Suggested.lean` (unchanged) | elaborated at this head | warnings: `sorry` at lines 61, 79, 104 only, plus one `#check` output | stands | none |

The rows for the untouched statements stand as in the previous review, of `adf8bb9`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (new entry) | ResolutionInPositiveCharacteristic §§8.1, 8.2, 9.1–9.4 (as consumer) | yes, in this pull request | yes | each cites StableReduction §2.9 on its *Needs:* line; 8.2 also §2.5 |
| ResolutionInPositiveCharacteristic 8.2 | StableReduction §2.5 | yes | yes | base change with twisting sheaves; `Proj` over an affine base |
| ResolutionInPositiveCharacteristic 8.1, 8.2, 9.1–9.4 | StableReduction §2.9 | yes | yes | (a)–(e) as in the first table |

- Cross-roadmap citations resolved: 7 (six *Needs:* lines of the consumer citing §2.9, one citing §2.5), each read in the consumer's README at this head.
- Library at the pin: the two names of C01 searched again in the pinned Tau Ceti; absent, with `exists_finrank_le_two_and_iso_projectiveLine_of_genus_eq_zero` at `Curves/StableReduction/GenusZero.lean` and `splitSingularLocusIso` at `Curves/Node/Branches.lean`.
- Automatic checks: all passed. Dependency check: `depcheck: 130 roadmaps, 617 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 18fd259ddd45`. Elaboration of `Suggested.lean`: `sorry` the only warning. `metadata.toml` has `core = true`. No fingerprint of the folder changes; no change outside the pull request's own folders.
- The change: 7 insertions, 0 deletions, one list entry in `## Downstream consumers`; no section, target, source, layer or Lean declaration added or removed; no gap wording, HTML comment or process word in it. Of the fifteen sampled targets, §2.5 is the one the changed text cites; it was read for what the entry says of it.
- The pull request's text: "in `StableReduction` one naming it as the user of §§2.5 and 2.9; nothing else in those folders changes" agrees with the head (one section §2.9 at the end of Layer 2 and this one entry; 56 insertions, 0 deletions against the merge base). The title names the roadmap the pull request adds; the description lists this folder as a supplier addition.
- Overlap facts: one other open pull request changes this folder and merges cleanly with this one; no id this README cites is dropped or defined only by an open revision.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations (main), JacobianChallenge (main) and AlgebraicModuliForArithmeticGeometryPartII (main), with AlgebraicGromovWittenTheory (open) as in the previous review; nothing shared. The diff adds no object.

Source independence: changed passages only; 1 passage (the consumer entry) compared with 1 source (the Stacks tags of §2.9), none shared; largest share the Stacks Project, 79 of about 92 locators; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: §2.9 is the projectivity of the Stacks Project (§29.44), which ResolutionInPositiveCharacteristic uses for H-projective resolutions and compactifications toward Jannsen's (RS)_k; the roadmap's headlines are the stable reduction theorems of Deligne–Mumford (1969) and Artin–Winters (1971). Rests on the README and the Stacks Project.

Scope: mainstream mathematics — §2.9 states the H-projective morphisms of the Stacks Project (read at the tags), which are Hartshorne's projective morphisms (Springer GTM 52, 1977, §II.4; venue known, text not opened). The headlines are unchanged: Deligne–Mumford, Publ. Math. IHÉS 36 (1969), and Artin–Winters, Topology 10 (1971).

## Filed text

Filed text: none found.

## Not verifiable

- Hartshorne, §II.4, is named only for the scope line; its text was not opened (paywalled), and no locator of the roadmap rests on it.

## Source issues

- none

## For the human reviewers

- none
