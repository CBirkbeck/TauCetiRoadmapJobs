# Review of PCurvature (pull request #5711 at b7fc82d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `60e6463`. The three changed passages of `TauCetiRoadmap/PCurvature/README.md` (*Downstream consumers*, the last paragraph of *Research context*, *Out of scope*) were read against GaussManinAndKatzPCurvature at this head and against Katz 1970; no target, layer, supplier or Lean declaration changes, and nothing blocks. Accepted, with two small corrections: Katz 1970, Theorem 5.10 is handed to a roadmap that states only its constant-coefficient case, and the consumer list loses K3Surfaces §0.2. Katz 1972 could not be read, which is noted for the human reviewers.

## Previous findings

- none to account for: the previous report on this folder was an acceptance, of another pull request, with no finding.

## C01 — Theorem 5.10 of Katz 1970 is handed to GaussManinAndKatzPCurvature, which states only the constant-coefficient nilpotence bound, by Corollary 7.5

In *Out of scope* (lines 732–734) the new sentence reads "the nilpotence of their `p`-curvature (Katz 1970, Theorem 5.10) and Katz's `p`-curvature formula (Katz 1972, Theorem 3.2) are GaussManinAndKatzPCurvature's". A reader who follows the pointer for Theorem 5.10 finds no such target. Theorem 5.10 takes a coefficient object `(ℰ, ∇)` in `Nilp^ν(X/T)` and proves, through the Čech spectral sequence (5.10.0), that `H^i_{dR}(X/S, (ℰ, ∇))` with its Gauss–Manin connection lies in `Nilp^{ν·τ(i)}(S/T)`. GaussManinAndKatzPCurvature builds the Gauss–Manin connection on `ℋ^m_{dR}(X/S)` with constant coefficients only (its §3.2), and its nilpotence statement is §4.3, item 4: `(ℋ^m_{dR}(X/S), ∇_{GM}) ∈ Nilp^{h(m)}(S/T)`, cited to Katz 1970, Corollary 7.5, by the conjugate spectral sequence. Its README cites Theorem 5.9 (in §1.3) and never Theorem 5.10.

The smallest change: give the locator the other roadmap uses and say what stays outside, for instance "the nilpotence of their `p`-curvature for constant coefficients (Katz 1970, Corollary 7.5) and Katz's `p`-curvature formula (Katz 1972, Theorem 3.2) are GaussManinAndKatzPCurvature's; the stability of nilpotence under higher direct images with nilpotent coefficients (Katz 1970, Theorem 5.10) is a research consumer". The pull request's description repeats the hand-over of Theorem 5.10 in its second bullet and would change with it. (Alternatively the new roadmap could state Theorem 5.10; that is for its own review.)

## C02 — *Downstream consumers* no longer names K3Surfaces §0.2, which is on `main` and uses §§0.1–0.3

The text at the merge base said "Among open roadmap pull requests, K3Surfaces §0.2 uses the restricted `p`-power of global derivations, which is 0.3 here"; the head (lines 638–640) names GaussManinAndKatzPCurvature alone. K3Surfaces is now on `main` and its §0.2 and supplier table cite PCurvature §§0.1–0.3; DiophantineApproximationAndTranscendence §5.8 (*Needs:* PCurvature §§1.1, 1.3–1.5) and GroupSchemesOverABase (restricted Lie algebras, Layer 0) cite it as well. A reader of the section would conclude that Layer 0 has no consumer. Keeping the K3Surfaces sentence without "Among open roadmap pull requests", and optionally adding the other two, would repair it. The description does not mention that the K3Surfaces sentence is removed.

## Verified sound

| Statement | Instances | Values each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 `ψ(D) = (∇_D)^p − ∇_{D^p}` (cited by the changed consumer sentence), rank one, `∇ = d + a dx`, `D = d/dx` | `p = 2`, `a = x`; `p = 2`, `a = 1/x`; `p = 3`, `a = c/x` | direct: `a′ + a² = 1 + x²`; `1/x² + 1/x² = 0`; `(c³ + 2c)/x³ = (c³ − c)/x³`. Formula of 2.3 `a^p + D^{p−1}(a)`: same three values | agree; zero exactly for `c ∈ 𝔽₃` | none |
| 1.2 `ψ(aD) = a^p ψ(D)` (cited by the same sentence) | `p = 2`, `D = d/dx`, multiplier `x`, `∇ = d + b dx` | `(xD)^{[2]} = xD`; `ψ(xD) = xb + x²b′ + x²b² − xb = x²(b′ + b²)`; right side `x²·ψ(D) = x²(b′ + b²)` | agree | none |
| 1.1 against its consumer DiophantineApproximationAndTranscendence §5.8 (sign convention `d/dz − c/z`) | odd `p`, `a = −c/z` | `D^{p−1}(z^{−1}) = (p−1)!·z^{−p} = −z^{−p}`, so `a^p + D^{p−1}(a) = −c^p z^{−p} + c z^{−p}`; the consumer states `(c − c^p)·z^{−p}` | agree | none |
| *Out of scope*, "nilpotence … (Katz 1970, Theorem 5.10) … are GaussManinAndKatzPCurvature's" | Katz 1970 Theorem 5.10 (Katz1970 lines 804–814); the other roadmap's §3.2, §4.3 item 4, §1.3 | source: coefficients in `Nilp^ν(X/T)`, exponent `ν·τ(i)`; roadmap: constant coefficients, exponent `h(m)`, Corollary 7.5; Theorem 5.10 not cited there | pointer names a theorem the owner does not state | C01 |
| *Research context*, "Katz's local monodromy theorem (Katz 1970, §14)" | Katz 1970 §14 (Katz1970 lines 1987–1999) | §14 is the application to the local monodromy theorem; Theorem 14.1 carries that name | locator correct | none |
| *Downstream consumers*, "globalizes 1.1–1.3, 1.5 and 2.0–2.2" | the other roadmap's *Needs:* lines and contract | §1.2 *Needs:* PCurvature §§1.1–1.3, 2.0–2.2; §1.3 *Needs:* PCurvature §1.5; contract lists §§1.1–1.3, §1.5, §§2.0–2.2 | sentence matches | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers | GaussManinAndKatzPCurvature (no section; a consumer, not a supplier) | yes, in this pull request | yes: its §§1.2–1.3 consume the listed sections | not a *Needs:* citation |
| Out of scope | GaussManinAndKatzPCurvature (no section; ownership pointer) | yes | formula: yes (§5.2); nilpotence: constant coefficients only (§4.3) | C01 |

- Source locators checked against the text, 3: Katz 1970 Theorem 5.10, §14 with Theorem 14.1, and the heading of Corollary 7.5 (Numdam PMIHES_1970__39__175_0). No target of the seeded sample lies in a changed passage.
- Cross-roadmap citations resolved, 6: the other roadmap's §1.2, §1.3, §4.3, §5.2, §5.3 and its PCurvature contract at this head; consumers on `main` read: K3Surfaces §0.2, DiophantineApproximationAndTranscendence §5.8, GroupSchemesOverABase.
- Record: no heading, layer, item or Lean declaration is removed, retitled or added; 36 headings and 19 declarations as at the merge base.
- Changes outside the folder: `TauCetiRoadmap/GaussManinAndKatzPCurvature/README.md` and `metadata.toml` only, the pull request's own new roadmap.
- Dependency check, run for this review: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The new roadmap is named only as a consumer and as the owner of out-of-scope material, never as a supplier.
- Automatic checks: every count 0 except the outside-folder count (2), set aside below. Elaboration of `TauCetiRoadmap/PCurvature/Suggested.lean`: exit 0, 11 `sorry` warnings, nothing else; the file is unchanged, so no probe was rerun.
- Description against the head: its second bullet matches the three changed passages, apart from the points of C01 and C02; the title names only the new roadmap.
- Another open pull request (#5417, metadata marks) changes this folder and merges cleanly with this head.

Overlap check: read AlgebraicFoliations (the only entry of the three closest-roadmap lists, open); nothing shared: it cites PCurvature §§0.2–0.3 and owns no `p`-curvature object. GaussManinAndKatzPCurvature's scope leaves affine `p`-curvature, nilpotence and Cartier descent to this roadmap and takes the scheme-level statements; no object has two owners.

Source independence: changed passages only, 3 passages compared with 1 source (Katz 1970), none shared; arrangement not compared, since no layer is added, removed or reordered; Katz 1972 could not be read.

Research link: Layers 0–2 are the affine `p`-curvature and Cartier descent of Katz 1970, §5, used for the local monodromy theorem (Katz 1970, §14) and Katz's `p`-curvature formula (Katz 1972); Layer 4 is the rank-one Grothendieck–Katz case (Honda; Chudnovsky 1985). Rests on the README's Research context and on Katz 1970 as read.

## Not verifiable

- Katz 1972, Theorem 3.2 (the `p`-curvature formula) and Theorem 5.1 (Picard–Fuchs case): *Invent. Math.* 18 is behind the publisher's paywall and no legal copy was found; the numbers agree with those GaussManinAndKatzPCurvature gives, which is not independent evidence.

Automatic checks set aside as false positives: the count of files changed outside the folder (2), which are the README and metadata of the new roadmap that this same pull request adds and that has a review of its own.

## Source issues

- none

## For the human reviewers

- Not tested: the two new locators into Katz 1972 (`TauCetiRoadmap/PCurvature/README.md` lines 730 and 733) were not read against the paywalled article.
