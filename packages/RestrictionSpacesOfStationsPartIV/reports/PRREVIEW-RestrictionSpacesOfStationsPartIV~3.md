# Review of RestrictionSpacesOfStationsPartIV (pull request #9137 at b1f4b7f)
**Verdict:** accepted

**Summary.** The corrected branch-only assertion resolves the previous finding without changing the fork definition or the order-zero case. Accepted for a human's final approval, with no findings, small corrections or format notes. No additional decision is requested from the human reviewers.

## Previous findings

- R01 — repaired: the Check of 2.7, `TauCetiRoadmap/RestrictionSpacesOfStationsPartIV/README.md:336`, now says “No branch element forks itself.” Its argument applies to β(i); the unit self-fork and 5.18(a)'s order-zero split remain valid.

## Verified sound

The model below tests the local algebra only; it is not asserted to supply a full prism.

| Statement | Instances tried | Left side or construction | Right side or comparison | Result | Change |
| --- | --- | --- | --- | --- | --- |
| 2.7 Check: branch self-fork | R=ℤ_p[[u]], β=p−u, F=R[1/(pu)], p=2,3 | Modulo β, F/(β)=ℚ_p; β(a+b) maps to 0 | 1 maps to 1; 0≠1 | No self-fork in either case | R01 repaired |
| 2.7 Check: β and 1 | Same model; focus chosen as 1 | Bézout: 0·β+1·1=1 | Focus residues: 1 mod β, 0 mod 1 | Fork and focus valid | none |
| 2.7: unit negative control | x=y=1 | Bézout: 1·1+0·1=1; both clean | Fork(1,1)=true; 1 is not a branch | Corrected label permits this case | none |
| 5.18(a): zero-order cabins | m_X=m_Y=0 | c_X=c_Y=1; lock=lat(1)=F | SplitJoint=Fork(1,1)=true | Consistent with corrected Check | none |

Untouched adversarial rows stand as in the previous review of e5203eb.

- Sources: six relevant declarations read in OAI26lib at 25d68c0: `Rectangle/Local/CRT.lean` (Fork, Fork.focus), `Rectangle/Local/Principal.lean` (clean_one, clean_beta, atX_ι_zero), and `Rectangle/Lens/Side.lean` (Cabin.split_off). The affected seeded target 5.18 was checked; other seeded targets are unchanged.
- Libraries: Mathlib `Mathlib/RingTheory/Coprime/Basic.lean:46,62,98` gives the Bézout definition, self-coprimality iff being a unit, and coprimality with 1. Cleanness contracts divisibility to T; a branch unit would give N(β,U)=1, contradicting 1.3(c)'s q>1.
- Citations: the changed 2.7 Check uses internal 1.5(c), supported by 1.3(c); its section has no cross-roadmap Needs citation. No supplier citation or ownership changes.
- Automatic checks: all supplied checks passed, including the targeted build, dependency, section and supplier-gap checks. Independent dependency and section reruns also pass, as recorded below; the targeted Lake build succeeds (2700 jobs).
- Elaboration: Suggested.lean and the three-declaration `#check @name` probe succeed with only the intended `sorry` warning; signatures agree with the README and no binder is lost. No Lean declaration changed.
- Filed text: one section compared, §7 of board issue 41563; departures: none. The added Check's corrected label changes no filed statement, status or citation.
- Change and description: precisely one label gains “branch”; no section, target, source or declaration is added or removed, no outside-folder changes, and no fingerprint transition. The title and description, including the roadmap-summary block, remain accurate; `core = true` is present.

Dependency and section output:

```text
depcheck: 151 roadmaps, 783 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 2fbaa0e8bd10 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: the previous scope reads of RestrictionSpacesOfStationsPartVI, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartX, RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStations stand. Prisms belong to PressureLawsAndTaggedPacketsPartIII; forks, foci and these lattice constructions belong here. This label repair introduces no object, supplier or competing ownership; no full duplication audit was repeated.

Source independence: changed passages only — one Check compared with OAI26lib's three relevant files; no copied prose or reused source material. The previous locator inventory remains unchanged: OAI26lib has the largest share, all 22 primary target-locator paragraphs (43 file citations). No layer changed, so the previous independent-arrangement assessment stands.

Research link: the source is OpenAI's 2026 formal arithmetic development: OAI26TSF §16.3 computes local quotient lengths and conductors; OAI26BSD §3.4.4 uses lifted character units in dyadic index bounds. The README and PartV/VI consumer contracts connect the prism versions to fair-boat constructions and the three conditional arithmetic assemblies.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments,” covers the unrefereed [openai/math](https://github.com/openai/math) development, meeting the publication, personal-mathematics and importance tests. The field is number theory; native modules, ideals and localisation supply its lowest rung. The cited author is OpenAI, not CBirkbeck; OAI26TSF/OAI26BSD are preprints, not journal publications.

## Not verifiable

- The external OAI26lib build was not rerun; the relevant source declarations and proof terms were read. No text needed for this repair was unavailable.

## Source issues

- none

## For the human reviewers

- none
