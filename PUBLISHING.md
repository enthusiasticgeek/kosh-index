# How to Publish to the Vāṇī Kosh Registry

Publishing is **gated**: you must read the legal agreement, apply, and be
approved by the registry operator before `vanic publish` will work.

---

## Step 1 — Read the Publisher Agreement

```
vanic apply-publisher
```

This fetches and prints the [PUBLISHER_AGREEMENT.md](PUBLISHER_AGREEMENT.md).
Read every section before proceeding.

---

## Step 2 — Submit your application

```
vanic apply-publisher --accept-agreement
```

This:
1. Verifies your `gh` CLI is authenticated (`gh auth login` first if needed).
2. Checks you are not already approved or blacklisted.
3. Opens a public GitHub issue in this repository titled
   **"Publisher application: \<your-username\>"** with a record of your
   agreement acceptance.

You will receive a confirmation with the issue URL.

---

## Step 3 — Wait for operator review

The registry operator (`enthusiasticgeek`) will review your application. This
typically takes a few days. You will be notified via the GitHub issue when:

- ✅ **Approved** — your username is added to `governance.json →
  allowed_publishers`. You can now run `vanic publish`.
- ❌ **Denied** — the issue is closed with an explanation.

---

## Step 4 — Publish your package

Once approved, from your package's root directory:

```
vanic publish
```

Requirements:
- `vani.toml` must have `[package].version = "X.Y.Z"`.
- Your `vani.toml` or package must include a license declaration.
- The `gh` CLI must be installed and authenticated.

---

### What `vanic publish` does

1. Reads `[package].name` and `version` from `vani.toml`.
2. Runs the safety gate (`vanic audit-safety src/lib.vani`): every eligible
   function must carry `#[bounded_stack]` and `#[wcet]`. A missing one is
   reported with the exact value to add -- add that value, do not derive
   your own. Run the gate yourself first to see problems before publishing.
3. Builds a tarball and computes its SHA-256.
4. Creates a GitHub Release **in this repository** (tag `<name>-v<version>`)
   and appends one line to `index/<name>.json` (one JSON line per version:
   `name`, `version`, `cksum`, `deps`, `yanked`). It pushes to this
   repository's remote directly; a local clone does not see it until you
   pull.

### After publishing

1. **Pull and verify.** `git pull --ff-only` here, then check that every
   version you published has its line in `index/<name>.json` and its
   release (`gh release list -R enthusiasticgeek/kosh-index`). Also check
   that no earlier line disappeared (`git diff <before> HEAD -- index/` shows
   only additions). An old `vanic` (before the BUG-197 fix) could drop an
   entry when the same package was published several times in a row.
2. **Update the prose by hand.** `vanic publish` does not touch
   `portal/src/catalog.md` (each package's `**Version:**` line) or
   `ROADMAP.md` (the package table). Update both to the published versions.

### Publishing several packages

- **Dependencies first.** A package bundles (vendors) its dependencies; publish
  the leaves first, then the packages that bundle them, after refreshing
  their `vendor/` copies from the leaves' repos and re-running their tests.
  Example order (2026-12-23): calculus, matrix, bignum, complex, discrete,
  geometry -> algebra, interval, optimize, pde, probability, sparse, tensor,
  signal, vectorcalc, curve25519, slhdsa, csprng -> symbolic, ml, pki, ssh,
  tls13, ieee80211, netstack, mqtt.
- **Compare by content, not version.** A vendored copy can carry the right
  version number and older code (copied mid-release). Compare the files.
- **After a compiler cost-model change** (vanic charges something it did not
  before), packages may stop compiling because their declared budgets are
  now below the true worst case. `vani-compiler/tools/rebaseline_budgets.py
  <package>` raises them to the checker's estimates and flags any that more
  than doubled for review; say why in the release commit.
- **Held packages.** cuda, rocm and tensorrt are deliberately not published
  until they are verified on real GPU hardware.

---

## Governance

The authorised publisher list, pending applications, and blacklist all live in
[`governance.json`](governance.json). The Operator controls this file.

When the vāṇī project grows, governance may transfer to a committee. The
`allowed_publishers` list in `governance.json` is the single source of truth —
no compiler update is needed for a governance change.

---

## Blacklisting and Appeals

If you are blacklisted, `vanic publish` will show:

```
publish rejected: 'username' has been blacklisted from this registry.
Reason: <reason>
Since: <date>
To appeal, open an issue at https://github.com/enthusiasticgeek/kosh-index
```

To appeal, open an issue labelled **`blacklist-appeal`** explaining your
situation.

---

## Reporting a violation

If you believe a published package contains malware, violates the agreement, or
infringes your rights:

1. Open an issue in this repository.
2. Apply the appropriate label: `violation-report`, `takedown-request`, or
   `security`.

The Operator will review and remove offending packages promptly.

---

## Contact

All governance communication happens via GitHub issues in this repository:
**https://github.com/enthusiasticgeek/kosh-index**
