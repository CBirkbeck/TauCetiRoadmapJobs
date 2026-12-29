# Review of QuantumGroupsAtRootsOfUnity (pull request #9991 at 4cea686)
**Verdict:** accepted

**Summary.** Accepted: the four-line repair correctly names the SchubertGeometry inputs for the rank-one comparison at `q = 1`. The title and description match the change, and no blocking finding remains. One small correction in untouched text is carried forward for a separate pull request; there are no format notes or outstanding questions for human reviewers.

## C01 — Untouched text: README §§1.4 and 2.1 omit supplier sections from their Needs lines

An implementer following these Needs lines misses inputs that the sections themselves use. In `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`, §1.4 identifies its simple with “QuantumEnvelopingAlgebras 6.1's `L_ζ(λ)`” at line 393, but its Needs line at 395 omits §6.1. The integrality route in §2.1 uses the root vectors of QuantumEnvelopingAlgebras §2.2 at line 715, but the Needs line at 723 omits §2.2. The layer dependency paragraphs do not supply either omission. Add those citations in a separate pull request: these passages are unchanged from this PR's merge base.

## Previous findings

The previous report had no blocking findings. Its two small corrections are accounted for here:

- C01 — repaired: README lines 105–106 now name SchubertGeometry S3.2 and S5.5–S5.6 for the `q = 1` comparison, matching §7.1, lines 1275–1281. The description names the same use.
- C02 — not repaired: the supplier omissions in README §§1.4 and 2.1 remain at lines 395 and 723. They remain outside this PR's change and are carried as C01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.1 at `q = 1`, cited by the repaired sentence | `SL₂`, `λ = nω`, `n = 0, 1, −1, −2`; any field | Čech dimensions `(h⁰,h¹)`: `(1,0),(2,0),(0,0),(0,1)`; induction comparison gives the same; dominant higher cohomology is zero | sign and vanishing agree | none |
| Rank-one flag in the repaired sentence | `SL₂`, `GL₂`, `PGL₂`, standard Borel | Each quotient parametrizes lines in `k²`: chart `[1:t]` plus `[0:1]`, hence `ℙ¹` in all three cases | agrees | none |
| C01: missing prerequisite citations | §1.4 simple identification; §2.1 root-vector route | §6.1: one use, zero Needs citations; §2.2: one use, zero Needs citations | inherited omissions | separate PR |

The rows for untouched statements stand as in the previous review of `0fc5018`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Milestone A / §7.1 | SchubertGeometry S3.2 | yes | yes | README lines 430–444: induced modules identify with sections on the full flag |
| Milestone A / §7.1 | SchubertGeometry S5.5 | yes | yes | README lines 855–859: higher cohomology vanishes for dominant weights in positive characteristic |
| Milestone A / §7.1 | SchubertGeometry S5.6 | yes | yes | README lines 861–881: integral comparison, characteristic zero and arbitrary fields |

- Changed citations: all three supplier sections opened on main `aa2e3f8`; their weight convention agrees with §7.1. No new source locator; no seeded target is changed.
- Automatic checks supplied for this head: every check passed, including the targeted build and supplier-gap check; none set aside.
- Dependency check rerun: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`.
- Section check rerun: `sections: 0 finding(s) against e145b3d16013 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration rerun: `Suggested.lean` exits 0 with 19 warnings, all `declaration uses sorry`; no Lean declaration changed, so signature and one-tactic probes were not repeated.
- Fingerprints: all 80 transitions are read as editorial; only the opening supplier summary changes, with no altered section obligation. The renamed record is the only change outside the folder.
- PR text: all eight explanatory bullets checked against their sections' Needs lines; 15 changed lines against the merge base, no removed or renumbered section or Lean declaration, and the overlap with #6828 is disclosed. `core = true` remains present.
- Filed text: none found.

Overlap check: read the scopes of TemperleyLieb, SpidersAndWebs, KacMoodyPartII and QuantumEnvelopingAlgebras; the repair adds no object. SchubertGeometry owns the newly named geometric comparison and vanishing inputs. #6828 retains the older paragraph; the description explains the shared-folder merge order. No overlap finding is introduced.

Source independence: changed passages only. One passage compared with its three cited SchubertGeometry sections, zero external sources; no copied expression or reused material found. No source locator changed, so the largest source share was not recomputed; no layer changed order or scope, so the arrangement comparison stands from the previous review.

Research link: Layers 8–9 are the tilting-module construction of fusion categories of Andersen 1992 and Andersen–Paradowski 1995, with Sawin 2006's bound. Layer 7 is Andersen 2003's strong linkage principle. This rests on the README's Summary and References.

Scope: mainstream mathematics — headline targets stated in Andersen, Comm. Math. Phys. 149 (1992); Sawin, J. Knot Theory Ramifications 15 (2006); Andersen, J. Algebra 260 (2003), these three venues verified by Crossref DOI records; also Andersen–Paradowski, Comm. Math. Phys. 169 (1995) and Lusztig, Birkhäuser 1993. The change adds no target.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
