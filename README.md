# C(26,9,3) = 39 · Comparator evidence

**Automated checks passed on Lean 4.35.0. Human review pending.**

[Verification report](LEAN435_COMPARATOR_REPORT.md) · [Project and logs](C26_Lean435_Comparator_Experimental.zip) · [Source changes](SOURCE_DIFF_419_TO_435.patch) · [Paper and original Lean 4.19.0 proof](https://doi.org/10.5281/zenodo.25433971)

The archived run records exit status 0 for both integrated `lake comparator` and `lake check` under bubblewrap 0.9.0. The comparator checked `Review26.exactCover` against [Challenge.lean](Challenge.lean). It accepted [Solution.lean](Solution.lean) using the default Lean kernel. The permitted axioms are propext, Classical.choice and Quot.sound. The negative controls rejected a placeholder proof, a mismatched statement and an unauthorized axiom.

## What was checked

The challenge asks for 39 indexed nine-element subsets of 26 points covering every triple of distinct points, and excludes every family of at most 38 blocks. Repetitions cannot improve the minimum. Its intentional placeholder specifies the theorem for comparison. The solution imports only C26Lean.Theorem2 and proves the challenge using C26.C26_9_3_eq_39.

The experimental copy changes tactics in eight of the 34 proof files. The other 26 are byte-identical to the published Lean 4.19.0 sources. These include the definitions, final theorem and all 13 certificate payload files (12 C2 shards and one C3 file). The C2 assembly module is also unchanged. The build log includes unused simplification arguments and deprecation warnings. The placeholder warning belongs to the challenge alone.

## Reproduce the successful run

Use Linux with Lean 4.35.0, Lake, Bash, GNU core utilities, unzip and bubblewrap. Start in the root of this repository. Keep the certificate builds sequential.

```bash
sha256sum -c SHA256SUMS
unzip C26_Lean435_Comparator_Experimental.zip
cd C26_Lean435_Comparator_Experimental
sha256sum -c SHA256SUMS.txt
cd C26_Lean_435
CLEAN_FIRST=1 bash scripts/build_435.sh
LEAN_NUM_THREADS=1 lake comparator --config comparator.json
LEAN_NUM_THREADS=1 lake check
```

Inspect the logs under the extracted archive's `logs/` directory. The evidence ZIP SHA-256 is `8eea813696f8a1a41aef317179917fcc697f96de390ef2268e8b628f15cde2b1`.

## Version and review scope

The published [Lean 4.19.0 release](https://github.com/jamessmath/c26-covering-design/releases/tag/v1.0.0) is unchanged. The earlier standalone comparator stopped during export of the 4.19.0 challenge. The root prepare.sh and configuration.json document that earlier setup. Use the self-contained 4.35.0 project inside the ZIP for the successful procedure. The challenge and solution match commit bc444072290ccd91acf856b47b3d8712ec2eb877.

The original report records the state at the time of the run. These files are shared for technical review. No human attestation, peer review or Diderot certificate is claimed. A human reviewer should compare Challenge.lean, Defs.lean and Solution.lean with the paper, especially Sections 1, 6 and 8.

James S. directed the work. Neon developed the formalization and ran the tests. ChatGPT assisted with the review and preparation of these materials. Original code under MIT and writing under CC BY 4.0.
