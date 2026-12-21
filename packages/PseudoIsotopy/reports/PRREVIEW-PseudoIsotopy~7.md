# Review of PseudoIsotopy (pull request #7162 at 845d4fd)
**Verdict:** accepted

**Summary.** Accepted: no blocking findings remain, and the description now correctly names the Whitehead supplier sections and their merge order. This incremental re-review has no small corrections or format notes. The previous limitations on verifying Igusa's construction and Hudson's theorem remain for human reviewers, together with the supplier merge order.

## Previous findings

- C01 — repaired: The description now says “Sections 2.4 and 4.2 cite WhiteheadTorsionAndSCobordism §§5.1–5.3; its pull request (#7153) merges first.” README lines 291 and 391 agree.
- R01 — repaired: The previously accepted collar comparison remains in §1.2, lines 162–176; Conventions 3 still distinguishes the germ and fixed-collar spaces. Neither passage changed.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Description: level preservation near the boundary, README §1.1 | M=[0,1]; g(x,t)=(x,t+x(1−x)t(1−t)) | At (1/2,1/2), pr₂g=9/16 versus pr₂=1/2; on x=0,1 both equal t; ∂ₜg≥3/4 | Hatcher–Wagoner membership does not imply membership in P(M); description retains the neighbourhood condition | none |

The rows for untouched statements stand as in the previous review of `845d4fd`.

- Change checked: 0 folder lines since `845d4fd`; no changes outside the folder; clean worktree at the specified full head.
- PR text: title, all quoted prose and the stated supplier order agree with the new folder, its four layers and three Lean declarations; no removed sections or declarations to disclose.
- Source and supplier sample: no changed source locators, targets or supplier citations; the previous seeded sample and supplier audit stand. The corrected description matches both Whitehead citations.
- Signatures: all three elaborated types compared with README §§1.1 and 3.4; no lost binder or changed statement. Earlier one-tactic probes stand.
- Automatic checks: the worker reports all passed, including the targeted build, dependency check, section check and supplier-gap check; none set aside.
- Dependency rerun: `depcheck: 66 roadmaps, 236 edges, 0 problem(s)`.
- Section rerun: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: WhiteheadTorsionAndSCobordism (#7153 at 4ac3b69)`; `sections: 0 finding(s) against 525aef3e2396 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration rerun: `lake env lean` passed with only two expected `sorry` warnings; no command remains running.

Overlap check: the previous audit of CerfTheory, KirbyCalculus, WhiteheadTorsionAndSCobordism, KnottedSurfaceMovies and SurfacesInFourManifolds stands for the unchanged folder. CerfTheory owns one-parameter foundations; WhiteheadTorsionAndSCobordism owns equivariant handle calculus; PseudoIsotopy owns the function-space comparison and two-parameter theory. No newly reported overlapping change or dropped supplier id.

Source independence: changed passages only; 0 changed roadmap passages and 0 new source comparisons. No layer was added, removed or reordered; the previous wording and independent-arrangement checks stand. HatcherWagoner1973 retains the previous largest share, approximately half of roughly 85 locators.

Research link: Layers 3–4 are Cerf's pseudo-isotopy theorem (Cerf 1970) and the Hatcher–Wagoner obstructions with Igusa's correction (Hatcher–Wagoner 1973; Igusa 1984), which Singh (2021) and Igusa (2021) use to study pseudo-isotopies of 4-manifolds. Rests on Singh2021 §1 and Igusa2021, Introduction.

Scope: mainstream mathematics — Cerf, Publ. Math. IHÉS 39 (1970), and Hatcher–Wagoner, Astérisque 6 (SMF, 1973), carry the theorem and the obstructions (venues read on the numdam scans); Igusa, Lecture Notes in Math. 1046 (Springer, 1984), carries the corrected sequence (venue from Singh's and Igusa's bibliographies; text not read). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Igusa 1984, Lecture Notes in Math. 1046, pp. 104–172: primary text unavailable; the sequence and components were checked through the cited later papers. Igusa2025 Theorem 7.1 explicitly identifies the Grassmann map in the case π₂M=0; its general identification was not independently verified.
- Hudson, *Concordance, isotopy, and diffeotopy*, Ann. of Math. 91 (1970): primary text not read; the previous verification through Munoz2023 Theorem 3.1, p. 12, stands.
- Siebenmann's torsion invariant: primary text not read; the previous verification through Cerf, Remarque 6, and Hatcher–Wagoner, p. 12, stands.

## Source issues

- **Error** in HatcherWagoner1973 at the main theorem, Introduction, p. 11: the source says the direct-sum classification holds for every connected compact manifold in its dimension range; it should require vanishing first k-invariant for that formulation; affects a stated result; corrected in print at Igusa, Lecture Notes in Math. 1046 (1984), as restated in Singh §1 and §8.
- **Misprint** in Igusa2021 at §2, p. 14: the source says the pseudo-isotopy term is π₁P(M); it should be π₀P(M), as in Introduction, sequence (0.2), p. 2; affects nothing.
- **Misprint** in Igusa2025 at Theorem 7.1(a), p. 23: the source says the second homology of the stable elementary group is K₃ of the group ring; it should be K₂ of the group ring; affects nothing.

## For the human reviewers

- The headline exact sequence and its general χ comparison still rest on the unread Igusa 1984 paper. Later restatements were checked; Igusa2025 Theorem 7.1 assumes π₂M=0 when identifying the Grassmann map geometrically.
- README lines 291 and 391 depend on WhiteheadTorsionAndSCobordism, open pull request #7153, which the description names as merging first. Its sections now resolve in the section check.
- Hudson's concordance theorem (§1.1) was checked only through Muñoz-Echániz, arXiv:2311.05541v3, Theorem 3.1; Hudson's paper was not read.
