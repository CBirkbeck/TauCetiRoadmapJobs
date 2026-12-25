# Review of ActivationOfProjectedProductsPartIV (pull request #9036 at ed3f058)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no finding remains. The route of 3.10(b) now ends with max((1 − q)·dens(R)·Π_k w_k, 0) < Λ(interior), which holds for every q > 0, and it is the offer of 3.9(b). Both earlier small corrections are repaired too (the description no longer calls the radar unconditional; Part I is no longer called planned). There are no small corrections and no format notes, and nothing is left for a human to decide beyond the final approval.

## Previous findings

- R01 — repaired: the route of 3.10(b) reads "Λ(interior) ≥ dens(R)·Π_k w_k, which is positive and, as q > 0, exceeds (1 − q)·dens(R)·Π_k w_k; hence max((1 − q)·dens(R)·Π_k w_k, 0) < Λ(interior)".
- C01 — repaired: the description reads "the radar needs no hypothesis on them; it still needs a bank arena, which modular prices supply, and the star scene has modular prices", which is 4.18(a)–(c); the README says "forms without the world rules".
- C02 — repaired: the Conventions read "Part I is ActivationOfProjectedProducts" and "the charts of ActivationOfProjectedProducts"; "the planned SimultaneousArithmeticRealizationPartV" stays, and that roadmap is still neither on main nor an open pull request.

## Verified sound

| statement | instances tried | values computed (README side / check side) | result | change |
|---|---|---|---|---|
| 3.10(b) route, last step | box [1, 2], ι empty, κ = 1, R = 2; q = 1/2, 1, 2 | Λ(interior) = 1/2 ≥ dens(2)·1 = 1/4 > 0; (1 − q)/4 = 1/8, 0, −1/4; max(·, 0) = 1/8, 0, 0, each < 1/2 | true for every q > 0 | none |
| 3.10(b) route, general | X = dens(R)·Π_k w_k with κ, R, w_k > 0; q > 0 | X > 0; (1 − q)X = X − qX < X ≤ Λ(interior); so max((1 − q)X, 0) < Λ(interior) | true; equals "offers" of 3.9(b) | none |
| 3.10(b) statement against its Check | Check's box, q ∈ (0, ∞) | offer (1 − q)/4 < 1/4 < 1/2 = mass; agrees with the route | consistent | none |
| 4.18 against the description's new sentence | (a), (b), (c) | (a) assumes a bank arena, no WAPI; (b) modular prices give costs with a bank arena at every v; (c) star scene, no hypothesis | sentence true | none |
| Conventions, "the charts of ActivationOfProjectedProducts" | open head of that roadmap | its Summary: a chart is a finite set of spots; its Conventions: a spot is a root or a declaration | parenthesis true | none |
| "its forms without the world rules" (guide to the layers; Scope and ownership) | title and statement of 4.18 | 4.18 drops WAPI only; wording now matches its title | true | none |

The rows for the statements the change does not touch stand as in the previous review, of `3b3c639`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.10 | §3.9 | yes | yes | (b): a spot offers r iff max(r, 0) < Λ(interior D) |
| 3.10 | ActivationOfProjectedProductsPartII §4.14 | yes | yes | boxes box(c, w) of its Conventions, used in (c) |
| 3.10 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cells, the cut rule |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) strict face inequalities; (c) density c/\|p\|^(d+2) of Λ |

- Change read: 10 lines of README.md in five places (guide to the layers, the family, words with other meanings, route of 3.10(b), Scope and ownership); no statement, Needs line, locator or Lean declaration changed; no section, target or source added.
- Source locators: none changed. The repaired sentence is this roadmap's own route step, checked by computation (rows above).
- Cross-roadmap citations resolved again for 3.10: 3, at the open heads of ActivationOfProjectedProductsPartII, PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV (table above); ActivationOfProjectedProducts read at its open head for the homonym note.
- Automatic checks, run again: dependency check `depcheck: 137 roadmaps, 677 edges, 0 problem(s)`; section check `sections: 0 finding(s)`; no supplier gap; no change outside the folder. Merge order: ActivationOfProjectedProductsPartIII, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII before this roadmap, ActivationOfProjectedProductsPartV after.
- Lean: `lake env lean` on Suggested.lean gives only `declaration uses 'sorry'` (line 69); the file is unchanged since the previous review, and its one declaration still equals README 3.12(c). metadata: `math.NT`, `core = true`.
- Pull request text: the title and description agree with this head (a new roadmap, three files, one Lean declaration, nine suppliers listed); the summary block names the end goals and the chain through ActivationOfProjectedProductsPartV as the README's Summary does.
- Filed text: one section compared (3.10, the filed text, board issue 41538); departures: none. Statement 3.10(b) is as filed; the last step of its route is an addition beyond the filed route, and is true.

Overlap check: read ActivationOfProjectedProductsPartV, ActivationOfProjectedProductsPartIII, PressureLawsAndTaggedPacketsPartIII; nothing shared. The change adds no object, and the lists on main and by results are empty.

Source independence: changed passages only: 5 passages compared with 2 sources (OAI26TSF, OAI26lib), none shared; the changed route step is the roadmap's own and is absent from the filed route. Largest share OAI26lib, cited in all 20 Locators lines; the change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: the headline targets are the bank, beacon and radar steps behind the activation inequality, OpenAI (2026), OAI26TSF Proposition 8.43 with Assumption 8.62 (pp. 203, 222), which that manuscript uses on its route to finiteness of Tate–Shafarevich groups. This rests on the README's Summary and Downstream consumers and on OAI26TSF §§8.5–8.7.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and importance tests for OAI26TSF and OAI26lib (openai/math at 25d68c0, machine-written, unrefereed). These carry 2.7(f), 2.8(b), 3.13(b) and 4.17 (earn_literal, from_scene, Light.shine, radar), and Theorem 8.45 at every prime. Field: number theory. No cited author matches CBirkbeck.

## Not verifiable

- OAI26lib AX/Prism/Rect.lean was not opened again in this round: the locator of 3.10 is unchanged, the previous review read it there (the offer assumes 0 < q only), and the repaired sentence is a route step with no source text, checked by computation.

## Source issues

- none

## For the human reviewers

- none
