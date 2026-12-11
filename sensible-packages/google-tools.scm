;;; sensible-packages --- google-tools: Google Antigravity, Google's CLIs and
;;; Google's official MCP servers, for a browserless audit-and-deploy workflow.
;;; Commentary:
;;;
;;; Five packages, one shell:
;;;
;;;   google-antigravity       the `agy' CLI from antigravity.google,
;;;                            upstream's flat native build (a single 338MB
;;;                            ELF; the tarball carries no license file --
;;;                            the Antigravity terms of service govern it)
;;;
;;;   node-google-clasp        `clasp' (@google/clasp), the Apps Script CLI:
;;;                            a real Node package whose runtime closure is
;;;                            297 registry tarballs, vendored from
;;;                            (sensible-packages clasp-modules) the dsh way
;;;
;;;   google-cloud-sdk         `gcloud', `gsutil' and `bq' from Google's
;;;                            rapid-channel tarball, its shell launchers
;;;                            exec'd through Guix's Python
;;;
;;;   node-google-workspace-cli
;;;                            `gws' (@googleworkspace/cli): Google
;;;                            Workspace's dynamic CLI, whose npm package is
;;;                            a Node dispatcher for a Rust binary -- the
;;;                            dispatcher is skipped and the binary is
;;;                            installed directly, the opencode-browse
;;;                            choice for the same upstream shape
;;;
;;;   node-google-cloud-mcp    `gcloud-mcp' (@google-cloud/gcloud-mcp),
;;;                            Google Cloud's official MCP server: an
;;;                            esbuild bundle whose only externals are ajv
;;;                            and ajv-formats, hand-vendored (six tarballs)
;;;                            because the other two hundred tree entries
;;;                            are already inside the bundle
;;;
;;; Together they are what the Owner's browserless audit-and-deployment
;;; workflow needs on a Guix system: `agy' wraps the other four plus curl,
;;; jq and python into its PATH, so one `guix shell google-antigravity'
;;; gives an agent the CLI, the CLIs it shells out to, and both MCP
;;; servers.  Everything here was measured against the exact pins: each
;;; build dies unless its command answers the packaged version.
;;;
;;; Hashes were computed in the packaging sandbox (no guix there) with
;;; curl + the nix-base32 encoder from scripts/bump-digests.sh, the same
;;; route every hash in this channel takes.
;;;
;;; Code:

(define-module (sensible-packages google-tools)
  #:use-module (guix gexp)
  #:use-module (guix packages)
  #:use-module (guix base32)
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module (guix download)
  #:use-module (guix build-system copy)
  #:use-module (guix build-system trivial)
  #:use-module (gnu packages base)
  #:use-module (gnu packages bash)
  #:use-module (gnu packages compression)
  #:use-module (gnu packages curl)
  #:use-module (gnu packages elf)
  #:use-module (gnu packages gcc)
  #:use-module (gnu packages node)
  #:use-module (gnu packages python)
  #:use-module (gnu packages web) ;jq
  #:use-module (sensible-packages clasp-modules)
  #:use-module (ice-9 match))

;;;
;;; Google Antigravity -- the `agy' CLI (vendor binary).
;;;

;;; Upstream's Unix installer (https://antigravity.google/cli/install.sh)
;;; resolves a per-platform JSON manifest and downloads the tarball named
;;; there; the manifest's URL is on the auto-updater Cloud Run domain, so
;;; the SOURCE here pins the storage.googleapis.com URL the current
;;; manifest names.  That URL carries the release build stamp
;;; (1.5.29-4984632496750592), not just the version: re-resolving it after
;;; a bump is `curl .../manifests/linux_amd64.json', whose sha512 upstream
;;; also publishes -- the pin below was verified against it.
;;;
;;; The payload is one stripped ELF (338MB: the runtime embeds its world).
;;; `readelf -d' reports only glibc sonames (libresolv, libpthread, libm,
;;; libdl, librt, libc, ld-linux) -- no zlib, no openssl, no libstdc++ --
;;; so patchelf rewrites the interpreter and nothing else, and the wrapper
;;; needs no LD_LIBRARY_PATH: the opencode-browse treatment, not the
;;; zcode-bin one.  `readelf -n' shows no x86 ISA property note, and no
;;; AVX2 requirement could be verified from here: whether the build runs on
;;; the channel's pre-Haswell Celeron is untested, unlike opencode-browse.
;;;
;;; The CLI self-updates in the background during regular runs when it can
;;; write its own file; on Guix the store path is read-only, so an update
;;; attempt just fails and the packaged pin stands.

(define %google-antigravity-version
  "1.5.29")

(define %google-antigravity-source
  (origin
    (method url-fetch)
    ;; Not the auto-updater manifest URL (a moving target and not a
    ;; tarball): the versioned GCS object the manifest resolves to.
    (uri
     "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.29-4984632496750592/linux-x64/cli_linux_x64.tar.gz")
    (file-name (string-append "antigravity-cli-" %google-antigravity-version
                              ".tar.gz"))
    (sha256 (base32 "0m9m4rdhgc25kk33kml54yw155jniw83v7fajv2dcyn7x0xvayk1"))))

(define-public google-antigravity
  (package
    (name "google-antigravity")
    (version %google-antigravity-version)
    (source
     %google-antigravity-source)
    (build-system copy-build-system)
    (supported-systems '("x86_64-linux"))
    (arguments
     (list
      ;; Vendor ELF: only the interpreter is patched below, and upstream
      ;; ships it stripped already.
      #:validate-runpath? #f
      #:strip-binaries? #f
      ;; The tarball is flat (no package/ prefix): its only member is the
      ;; `antigravity' binary, installed under lib/google-antigravity the
      ;; way every vendor payload in this channel lives under lib/<name>.
      #:install-plan
      #~'(("." "lib/google-antigravity"))
      #:phases
      #~(begin
          (use-modules (srfi srfi-13)
                       (ice-9 popen)
                       (ice-9 rdelim))
          (modify-phases %standard-phases
            (add-after 'install 'patch-elf
              (lambda* (#:key inputs outputs #:allow-other-keys)
                (let* ((out (assoc-ref outputs "out"))
                       (binary (string-append out
                                "/lib/google-antigravity/antigravity"))
                       (patchelf (string-append (assoc-ref inputs "patchelf")
                                                "/bin/patchelf"))
                       (loader (string-append (assoc-ref inputs "libc")
                                              "/lib/ld-linux-x86-64.so.2")))
                  ;; NEEDED is glibc-only and the binary dlopens nothing,
                  ;; so the store loader resolves every soname in its own
                  ;; glibc output: interpreter only, no rpath, no
                  ;; LD_LIBRARY_PATH -- the opencode-browse reasoning.
                  (invoke patchelf "--set-interpreter" loader binary))))
            (add-after 'patch-elf 'make-wrapper
              (lambda* (#:key inputs outputs #:allow-other-keys)
                (let* ((out (assoc-ref outputs "out"))
                       (bash (string-append (assoc-ref inputs "bash-minimal")
                                            "/bin/bash"))
                       (payload (string-append out
                                 "/lib/google-antigravity/antigravity"))
                       (wrapper (string-append out "/bin/agy"))
                       ;; The browserless audit-and-deployment workflow: agy
                       ;; drives the CLIs and MCP servers of the other four
                       ;; packages plus curl, jq and python, so they go on
                       ;; its PATH the way zcode's wrapper adds xdg-utils.
                       (path (string-join (map (lambda (input)
                                                 (string-append (assoc-ref
                                                                 inputs input)
                                                                "/bin"))
                                               '("node-google-clasp"
                                                 "google-cloud-sdk"
                                                 "node-google-workspace-cli"
                                                 "node-google-cloud-mcp"
                                                 "curl"
                                                 "jq"
                                                 "python")) ":")))
                  ;; A script, not a symlink: a symlink cannot set the
                  ;; PATH (or, one day, a flag) -- the devin-bin and
                  ;; autoclaw-bin precedent.
                  (mkdir-p (string-append out "/bin"))
                  (call-with-output-file wrapper
                    (lambda (port)
                      (format port "#!~a
export PATH=~a${PATH:+:$PATH}
exec ~a \"$@\"
" bash path
                              payload)))
                  (chmod wrapper #o555))))
            (add-after 'make-wrapper 'check-version
              (lambda* (#:key outputs #:allow-other-keys)
                ;; FATAL: the build dies unless the installed command
                ;; answers the pinned version -- a wrong-binary output can
                ;; never silently pass.  Measured behaviour of this exact
                ;; pin: `agy --version' prints the bare version and exits 0.
                (let* ((agy (string-append (assoc-ref outputs "out")
                                           "/bin/agy"))
                       (expected #$%google-antigravity-version)
                       (port (open-pipe* OPEN_READ agy "--version"))
                       (line (read-line port))
                       (status (close-pipe port))
                       (answer (if (string? line)
                                   (string-trim-both line) "")))
                  (unless (and (zero? status)
                               (string=? answer expected))
                    (error "agy --version does not answer the pinned version"
                           (list 'exit
                                 status
                                 'stdout
                                 line
                                 'expected
                                 expected)))
                  (format #t "agy --version answered: ~a~%" line))))))))
    ;; glibc for the store loader path patchelf installs in the binary;
    ;; patchelf to install it.  The other inputs exist for the wrapper's
    ;; PATH: the whole google-tools set plus curl, jq and python.
    (native-inputs (list patchelf glibc))
    (inputs (list bash-minimal
                  node-google-clasp
                  google-cloud-sdk
                  node-google-workspace-cli
                  node-google-cloud-mcp
                  curl
                  jq
                  python))
    (home-page "https://antigravity.google")
    (synopsis "Google Antigravity CLI (prebuilt)")
    (description
     "Antigravity is Google's agentic development platform.  This package
installs the @code{agy} command-line interface -- the same agent the
Antigravity IDE runs, driving the Gemini models with planning, workflows and
swarms -- from upstream's published prebuilt Linux x86_64 build.  The ELF
interpreter is patched for the Guix store; the binary needs nothing beyond
glibc.  The wrapper puts the channel's @code{clasp}, @code{gcloud},
@code{gws} and @code{gcloud-mcp} plus @code{curl}, @code{jq} and
@code{python} on @code{agy}'s PATH, so a single @code{guix shell
google-antigravity} is a complete browserless audit-and-deployment
toolkit.  Note the CLI is closed software under the Antigravity terms of
service, and its background self-updater cannot write to the read-only
store, so the packaged pin is what runs.")
    (license (license:non-copyleft "https://antigravity.google/terms"
              "Proprietary Google Antigravity terms of service — unfree."))))

;;;
;;; clasp -- the Apps Script CLI (@google/clasp, a real Node package).
;;;

;;; Upstream publishes no prebuilt binary: clasp is TypeScript compiled to
;;; build/src/*.js that a Node reads, and its runtime closure is 297
;;; registry tarballs (linux-x64, dev deps and other platforms' binaries
;;; dropped).  node-build-system does not fit, for the reason dsh's
;;; packaging states: it installs dependencies from *Guix* packages, and
;;; none of these exist upstream.  So the closure is vendored from
;;; (sensible-packages clasp-modules) -- generated by
;;; scripts/gen-clasp-modules.py, the regen-dsh-modules.py route -- and a
;;; trivial build reproduces `npm install -g' offline: one labelled input
;;; per tarball, a manifest that says where each one unpacks, the .bin
;;; links npm would create, and a launcher that execs Guix's node.  The
;;; whole assembly was smoke-tested against this exact pin before packing:
;;; `clasp --version' answers 3.4.1 on node 24, Guix's `node'.

(define %clasp-version
  "3.4.1")

(define %clasp-source
  (origin
    (method url-fetch)
    (uri (string-append "https://registry.npmjs.org/@google/clasp/-/clasp-"
                        %clasp-version ".tgz"))
    (sha256 (base32 "0plgq692ga64g71ljyyp7ig8l4qljxlhc496r1546q183yq9iysy"))))

(define %clasp-build-inputs
  ;; Guix wants its inputs as lists; (clasp-modules) keeps them as pairs.
  (map (lambda (entry)
         (list (car entry)
               (cdr entry))) %clasp-node-inputs))

(define (clasp-manifest-row kind a b)
  ;; One line of the manifest.  Fields are separated by a tab because
  ;; neither an npm install path nor a build-input label may contain one.
  (string-append kind
                 "\t"
                 a
                 "\t"
                 b
                 "\n"))

(define %clasp-manifest
  ;; What to unpack where, plus the bin links npm would create.  This is a
  ;; file the build reads rather than a value spliced into the gexp: Guix
  ;; serializes a list of lists as bare data, which the builder then tries
  ;; to evaluate as a procedure call.
  (plain-file "clasp-install-manifest"
              (string-append (apply string-append
                                    (map (lambda (entry)
                                           (clasp-manifest-row "unpack"
                                                               (car entry)
                                                               (cdr entry)))
                                         %clasp-node-install-plan))
                             (apply string-append
                                    (map (lambda (entry)
                                           (clasp-manifest-row "link"
                                                               (car entry)
                                                               (cadr entry)))
                                         %clasp-node-bin-links)))))

(define-public node-google-clasp
  (package
    (name "node-google-clasp")
    (version %clasp-version)
    (source
     %clasp-source)
    (build-system trivial-build-system)
    (inputs (list bash node))
    (native-inputs (append (list (list "tar" tar)
                                 (list "gzip" gzip)
                                 ;; Every input carries its own label: a list
                                 ;; that mixes labelled and unlabelled entries
                                 ;; makes Guix label the labelled ones twice.
                                 (list "clasp-manifest" %clasp-manifest))
                           %clasp-build-inputs))
    (arguments
     (list
      #:modules '((guix build utils))
      #:builder
      #~(begin
          (use-modules (guix build utils)
                       (srfi srfi-13)
                       (ice-9 match)
                       (ice-9 popen)
                       (ice-9 rdelim))
          (let* ((out (assoc-ref %outputs "out"))
                 (lib (string-append out "/lib/node_modules/@google/clasp"))
                 (bash (string-append (assoc-ref %build-inputs "bash")
                                      "/bin/bash"))
                 (tar (string-append (assoc-ref %build-inputs "tar")
                                     "/bin/tar"))
                 (gzip (string-append (assoc-ref %build-inputs "gzip") "/bin"))
                 (node (string-append (assoc-ref %build-inputs "node")
                                      "/bin/node"))
                 (tab (char-set #\tab)))
            ;; tar(1) delegates -z to gzip(1) and the trivial build system
            ;; puts no input on PATH.
            (setenv "PATH"
                    (string-append gzip ":"
                                   (getenv "PATH")))
            (define (unpack tarball target)
              (mkdir-p target)
              (with-directory-excursion target
                (invoke tar "xzf" tarball "--strip-components=1")))
            (define manifest
              (call-with-input-file (assoc-ref %build-inputs "clasp-manifest")
                (lambda (port)
                  (let loop
                    ((line (read-line port))
                     (rows '()))
                    (if (eof-object? line)
                        (reverse rows)
                        (loop (read-line port)
                              (cons line rows)))))))
            (unpack (assoc-ref %build-inputs "source") lib)
            (for-each (lambda (row)
                        (match (string-split row tab)
                          (("unpack" input path)
                           (unpack (assoc-ref %build-inputs input)
                                   (string-append lib "/" path)))
                          (_ #t))) manifest)
            ;; npm makes each declared bin entry executable and links it
            ;; into the .bin directory holding the package.  That directory
            ;; is created first: the entry it links to is reached through
            ;; it, and rewriting a file needs its parent to exist.
            (for-each (lambda (row)
                        (match (string-split row tab)
                          (("link" link target)
                           (let* ((file (string-append lib "/" link))
                                  (bin (dirname file))
                                  (prog (string-append bin "/" target)))
                             (mkdir-p bin)
                             (substitute* prog
                               (("^#!/usr/bin/env node.*" all)
                                (string-append "#!" node)))
                             (chmod prog #o755)
                             (symlink target file)))
                          (_ #t))) manifest)
            ;; The launcher is plain JavaScript, so the "binary" is node
            ;; reading it -- the dsh launcher shape.
            (mkdir-p (string-append out "/bin"))
            (let ((prog (string-append out "/bin/clasp")))
              (call-with-output-file prog
                (lambda (port)
                  (format port "#!~a\nexec ~a ~a/build/src/index.js \"$@\"\n"
                          bash node lib)))
              (chmod prog #o555))
            (for-each (lambda (file)
                        (install-file (string-append lib "/" file)
                                      (string-append out
                                       "/share/doc/node-google-clasp")))
                      (list "LICENSE" "README.md"))
            ;; FATAL: the build dies unless the assembled tree answers
            ;; the pinned version -- a stale or broken node_modules can
            ;; never silently pass.  Measured behaviour of this exact
            ;; pin: `clasp --version' prints the bare version and exits 0.
            (let* ((entry (string-append lib "/build/src/index.js"))
                   (expected #$%clasp-version)
                   (port (open-pipe* OPEN_READ node entry "--version"))
                   (line (read-line port))
                   (status (close-pipe port))
                   (answer (if (string? line)
                               (string-trim-both line) "")))
              (unless (and (zero? status)
                           (string=? answer expected))
                (error "clasp --version does not answer the pinned version"
                       (list 'exit
                             status
                             'stdout
                             line
                             'expected
                             expected)))
              (format #t "clasp --version answered: ~a~%" line))))))
    (home-page "https://developers.google.com/clasp/")
    (synopsis "Command-line tool for Google Apps Script development")
    (description
     "clasp is the official command-line tool for Google Apps Script
development: it creates, clones, pushes and pulls Apps Script projects,
manages deployments and versions, and runs Apps Script APIs from the
terminal, authenticating with the same OAuth flow @code{gcloud} uses.  This
package builds it from the @code{@google/clasp} npm release on Guix's
Node: the 297-tarball runtime closure is vendored and assembled offline,
reproducing @code{npm install -g} without any network access at build time.
Authentication needs a Google account; @code{clasp login} writes its
credentials under @file{~/.clasprc.json}.")
    (license license:asl2.0)))

;;;
;;; google-cloud-sdk -- gcloud, gsutil and bq (rapid-channel tarball).
;;;

;;; Google's archive has both a moving URL (google-cloud-cli-linux-x86_64
;;; .tar.gz, always the newest rapid release) and the versioned one below;
;;; a store derivation pins content, so the versioned URL is the source
;;; and the version is what https://cloud.google.com/sdk/docs/release-notes
;;; heads with.  The tarball is self-contained: bin/ holds POSIX shell
;;; launchers, platform/ the Python code, and a bundled CPython that the
;;; launchers fall back to when CLOUDSDK_PYTHON is unset -- Guix's python
;;; is pointed at instead, so nothing of the bundled interpreter runs.
;;;
;;; The launchers resolve their installation root by walking up from $0
;;; until they hit a directory named bin/, and they overwrite
;;; CLOUDSDK_ROOT_DIR with what they find -- so wrap-program (which keeps
;;; $0 on the wrapper and would resolve the root to $out) cannot be used
;;; here.  The wrappers below exec the real launchers instead, which sets
;;; their $0 to the real path and resolves the root inside the payload,
;;; and CLOUDSDK_PYTHON survives because the scripts only set it when
;;; unset.
;;;
;;; Guix's `python' is 3.12 at the pin this channel builds against;
;;; gcloud's own gate (bin/gcloud: `3.10 <= v <= 3.14') accepts it.

(define %google-cloud-sdk-version
  "595.0.0")

(define %google-cloud-sdk-source
  (origin
    (method url-fetch)
    ;; The versioned rapid-channel URL, not the moving alias: a derivation
    ;; pins content, and the alias's content moves with every release.
    (uri (string-append
          "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/"
          "google-cloud-cli-" %google-cloud-sdk-version "-linux-x86_64.tar.gz"))
    (sha256 (base32 "0d1ihlk0b985s6w15rpcq0wjsba5riiz9zxfnv1431xgih91l9kl"))))

(define-public google-cloud-sdk
  (package
    (name "google-cloud-sdk")
    (version %google-cloud-sdk-version)
    (source
     %google-cloud-sdk-source)
    (build-system copy-build-system)
    (supported-systems '("x86_64-linux"))
    (arguments
     (list
      ;; The payload's one ELF (gcloud-crc32c) is a static Go build with no
      ;; dynamic section to validate; the rest is scripts and Python.
      #:validate-runpath? #f
      ;; Vendor payload kept whole, the way zcode-bin keeps the deb's.
      #:strip-binaries? #f
      ;; The tarball's single top-level directory is kept under one
      ;; lib/google-cloud-sdk root because every launcher resolves its
      ;; installation root (CLOUDSDK_ROOT_DIR) by walking up from $0 to
      ;; the enclosing bin/ directory.
      #:install-plan
      #~'(("google-cloud-sdk" "lib/google-cloud-sdk"))
      #:phases
      #~(begin
          (use-modules (srfi srfi-13)
                       (ice-9 popen)
                       (ice-9 rdelim))
          (modify-phases %standard-phases
            (add-after 'install 'make-wrappers
              (lambda* (#:key inputs outputs #:allow-other-keys)
                (let* ((out (assoc-ref outputs "out"))
                       (bash (string-append (assoc-ref inputs "bash-minimal")
                                            "/bin/bash"))
                       (python (string-append (assoc-ref inputs "python")
                                              "/bin/python3"))
                       (sdk (string-append out "/lib/google-cloud-sdk"))
                       (coreutils (string-append (assoc-ref inputs "coreutils")
                                                 "/bin"))
                       (bin (string-append out "/bin")))
                  (define (wrap-program-with-env name)
                    ;; NOT wrap-program: these launchers overwrite
                    ;; CLOUDSDK_ROOT_DIR from $0, and a wrap-program
                    ;; wrapper keeps $0 on itself, resolving the root to
                    ;; $out.  Exec'ing the real launcher gives it $0 = the
                    ;; real path, so the root resolves inside the payload;
                    ;; CLOUDSDK_PYTHON survives because the launcher only
                    ;; sets it when unset.
                    (let ((wrapper (string-append bin "/" name))
                          (real (string-append sdk "/bin/" name)))
                      (call-with-output-file wrapper
                        (lambda (port)
                          (format port
                                  (string-append "#!~a\n"
                                   "export CLOUDSDK_PYTHON=~a\n"
                                   "export PATH=~a${PATH:+:$PATH}\n"
                                   "exec ~a \"$@\"\n")
                                  bash
                                  python
                                  coreutils
                                  real)))
                      (chmod wrapper #o555)))
                  (mkdir-p bin)
                  ;; The three entry points the workflow drives; the same
                  ;; treatment for docker-credential-gcloud, whose
                  ;; launcher is the same shape.  gcloud-crc32c is a
                  ;; static ELF that runs anywhere, and
                  ;; git-credential-gcloud.sh execs `gcloud' off PATH --
                  ;; both are linked, not wrapped.
                  (for-each wrap-program-with-env
                            '("gcloud" "gsutil" "bq"
                              "docker-credential-gcloud"))
                  (symlink (string-append sdk "/bin/gcloud-crc32c")
                           (string-append bin "/gcloud-crc32c"))
                  (symlink (string-append sdk "/bin/git-credential-gcloud.sh")
                           (string-append bin "/git-credential-gcloud.sh")))))
            (add-after 'make-wrappers 'check-version
              (lambda* (#:key outputs #:allow-other-keys)
                ;; FATAL: the build dies unless gcloud answers the pinned
                ;; version on Guix's python -- which is also what proves
                ;; CLOUDSDK_PYTHON took (the launcher would otherwise have
                ;; gone looking for the bundled interpreter).  Measured
                ;; behaviour of this exact pin: `gcloud version' leads
                ;; with "Google Cloud SDK 595.0.0" and exits 0.
                (let* ((gcloud (string-append (assoc-ref outputs "out")
                                              "/bin/gcloud"))
                       (expected (string-append "Google Cloud SDK "
                                                #$%google-cloud-sdk-version))
                       (config (string-append (getcwd) "/gcloud-smoke-config")))
                  (mkdir config)
                  (setenv "CLOUDSDK_CONFIG" config)
                  (let* ((port (open-pipe* OPEN_READ gcloud "version"))
                         (line (read-line port))
                         (status (close-pipe port))
                         (answer (if (string? line)
                                     (string-trim-both line) "")))
                    (unless (and (zero? status)
                                 (string=? answer expected))
                      (error
                       "gcloud version does not answer the pinned version"
                       (list 'exit
                             status
                             'stdout
                             line
                             'expected
                             expected)))
                    (format #t "gcloud version answered: ~a~%" line)))))))))
    (inputs (list bash-minimal python coreutils))
    (home-page "https://cloud.google.com/sdk/")
    (synopsis "Google Cloud CLI: gcloud, gsutil and bq (rapid channel)")
    (description
     "The Google Cloud CLI is the command-line toolset for Google Cloud
Platform: @code{gcloud} for creating and managing resources, @code{gsutil}
for Cloud Storage, and @code{bq} for BigQuery, plus the credential helpers
for Docker and Git.  This package installs Google's official rapid-channel
Linux x86_64 archive under one tree and wraps the @code{gcloud},
@code{gsutil} and @code{bq} launchers so they run on Guix's Python
(@code{CLOUDSDK_PYTHON}); the bundled CPython upstream ships for
standalone installs is never executed.  Login state lives under
@file{~/.config/gcloud} (@code{gcloud auth login} needs a browser or a
service-account key for the browserless path).")
    (license license:asl2.0)))

;;;
;;; gws -- the Google Workspace CLI (@googleworkspace/cli).
;;;

;;; Upstream's npm package @googleworkspace/cli is only a Node dispatcher
;;; (run.js): it finds and execs the platform binary the install.js script
;;; downloads from GitHub releases.  This module deliberately skips the
;;; dispatcher -- packaging it would drag a Node in for a job exec already
;;; does -- and installs the native binary from the platform tarball
;;; directly, the same choice opencode-browse-bin and devin-bin make for
;;; the same reason.  The tarball is flat: the `gws' binary plus LICENSE,
;;; README and CHANGELOG.
;;;
;;; `readelf -d' reports libgcc_s, libm, libc and the loader -- libgcc_s
;;; lives in gcc's lib output, so unlike opencode-browse this binary needs
;;; an rpath (the moli treatment).  `gws --version' answers "gws 0.22.5"
;;; on its first line and exits 0, with a "not an officially supported
;;; Google product" disclaimer on the second -- the smoke gate compares the
;;; first line only.  The CLI also speaks MCP itself (`gws mcp -s
;;; drive,sheets,gmail,script' runs a Workspace MCP server without any
;;; Node anywhere), which is why the workflow wants it on agy's PATH.

(define %gws-version
  "0.22.5")

(define %gws-source
  (origin
    (method url-fetch)
    ;; The GitHub release asset npm's install.js would fetch, not the npm
    ;; dispatcher package: the wrapper exists only to find and exec this
    ;; binary.
    (uri (string-append
          "https://github.com/googleworkspace/cli/releases/download/v"
          %gws-version "/google-workspace-cli-x86_64-unknown-linux-gnu.tar.gz"))
    (sha256 (base32 "07swihm7jsv4yhbvpk7bnqagqh028jyfr9v30354ra7isbdyqy6y"))))

(define-public node-google-workspace-cli
  (package
    (name "node-google-workspace-cli")
    (version %gws-version)
    (source
     %gws-source)
    (build-system copy-build-system)
    (supported-systems '("x86_64-linux"))
    (arguments
     (list
      ;; Vendor ELF: the rpath below is load-bearing, and upstream ships
      ;; the binary unstripped with symbols it may dlopen against.
      #:validate-runpath? #f
      #:strip-binaries? #f
      ;; The tarball is flat (no package/ prefix): the binary plus its
      ;; docs, kept side by side under one directory.
      #:install-plan
      #~'(("." "lib/google-workspace-cli"))
      #:phases
      #~(begin
          (use-modules (srfi srfi-13)
                       (ice-9 popen)
                       (ice-9 rdelim))
          (modify-phases %standard-phases
            (add-after 'install 'patch-elf
              (lambda* (#:key inputs outputs #:allow-other-keys)
                (let* ((out (assoc-ref outputs "out"))
                       (binary (string-append out
                                              "/lib/google-workspace-cli/gws"))
                       (patchelf (string-append (assoc-ref inputs "patchelf")
                                                "/bin/patchelf"))
                       (loader (string-append (assoc-ref inputs "libc")
                                              "/lib/ld-linux-x86-64.so.2"))
                       (rpath (string-append (assoc-ref inputs "gcc") "/lib")))
                  ;; libgcc_s comes from gcc's lib output, so the rpath
                  ;; names it -- the moli treatment.  NEEDED is otherwise
                  ;; glibc-only.
                  (invoke patchelf
                          "--set-interpreter"
                          loader
                          "--set-rpath"
                          rpath
                          binary))))
            (add-after 'patch-elf 'make-wrapper
              (lambda* (#:key inputs outputs #:allow-other-keys)
                (let* ((out (assoc-ref outputs "out"))
                       (bash (string-append (assoc-ref inputs "bash-minimal")
                                            "/bin/bash"))
                       (payload (string-append out
                                 "/lib/google-workspace-cli/gws"))
                       (wrapper (string-append out "/bin/gws")))
                  ;; A script, not a symlink: a symlink cannot add
                  ;; arguments, and the day this wrapper needs a flag the
                  ;; insertion point must already exist (the devin-bin and
                  ;; autoclaw-bin precedent).
                  (mkdir-p (string-append out "/bin"))
                  (call-with-output-file wrapper
                    (lambda (port)
                      (format port "#!~a\nexec ~a \"$@\"\n" bash payload)))
                  (chmod wrapper #o555))))
            (add-after 'make-wrapper 'check-version
              (lambda* (#:key outputs #:allow-other-keys)
                ;; FATAL: the build dies unless the installed command
                ;; answers the pinned version.  Measured behaviour of
                ;; this exact pin: `gws --version' prints "gws 0.22.5" on
                ;; its first line (the second is a support disclaimer),
                ;; and exits 0.
                (let* ((gws (string-append (assoc-ref outputs "out")
                                           "/bin/gws"))
                       (expected (string-append "gws "
                                                #$%gws-version))
                       (port (open-pipe* OPEN_READ gws "--version"))
                       (line (read-line port))
                       (status (close-pipe port))
                       (answer (if (string? line)
                                   (string-trim-both line) "")))
                  (unless (and (zero? status)
                               (string=? answer expected))
                    (error "gws --version does not answer the pinned version"
                           (list 'exit
                                 status
                                 'stdout
                                 line
                                 'expected
                                 expected)))
                  (format #t "gws --version answered: ~a~%" line))))))))
    ;; glibc for the store loader path patchelf installs in the binary;
    ;; patchelf to install it.  gcc's lib output holds libgcc_s on the
    ;; rpath; bash-minimal is the wrapper's interpreter.
    (native-inputs (list patchelf glibc))
    (inputs (list bash-minimal
                  (list gcc "lib")))
    (home-page "https://github.com/googleworkspace/cli")
    (synopsis "Google Workspace CLI (prebuilt)")
    (description
     "The Google Workspace CLI (@code{gws}) drives Google Workspace from
the terminal through a dynamic command surface built from the Discovery
Service: Drive, Sheets, Gmail, Calendar, Apps Script, Admin and the other
Workspace products, authenticating with a Google account (@code{gws auth
login}).  It also runs an MCP server itself: @code{gws mcp -s
drive,sheets,gmail,script} exposes those products to an MCP client with no
Node runtime involved.  This package installs the upstream-published
prebuilt Linux x86_64 binary from the @code{@googleworkspace/cli} GitHub
release (the npm package is a Node dispatcher that only downloads and
execs this binary); its ELF interpreter and rpath are patched for the
Guix store.")
    (license license:asl2.0)))

;;;
;;; gcloud-mcp -- Google Cloud's official MCP server (@google-cloud/
;;; gcloud-mcp).
;;;

;;; The npm package ships dist/bundle.js, an esbuild bundle with
;;; @modelcontextprotocol/sdk, yargs and zod already inside it.  What the
;;; bundle still requires at runtime are ajv and ajv-formats subpaths (the
;;; MCP SDK's schema validation), which pull ajv's own fast-deep-equal,
;;; fast-uri, json-schema-traverse and require-from-string -- six tarballs
;;; in all, hand-vendored here rather than generated, because a full
;;; generated tree would carry hundreds of packages the bundle already
;;; embeds.  The exact versions are the ones `npm install
;;; --package-lock-only' resolves for this pin (verified by assembling the
;;; tree and running the server against it on Guix's node's upstream
;;; counterpart).
;;;
;;; The server drives `gcloud' by exec'ing it off PATH, so the wrapper
;;; puts google-cloud-sdk's bin there: `gcloud-mcp --help' answers without
;;; it, but starting the server does not (measured: "Unable to start gcloud
;;; mcp server: Error: gcloud executable not found").

(define %gcloud-mcp-version
  "0.5.3")

(define %gcloud-mcp-source
  (origin
    (method url-fetch)
    (uri (string-append
          "https://registry.npmjs.org/@google-cloud/gcloud-mcp/-/"
          "gcloud-mcp-" %gcloud-mcp-version ".tgz"))
    (sha256 (base32 "1npankfrfs8hks5p8d1n9qb8krfjf9fllh5l9fq7yg3v39ja6ss3"))))

;;; The bundle's externals: ajv and ajv-formats plus everything those pull
;;; at the subpaths the bundle requires (ajv/dist/runtime/*,
;;; ajv-formats/dist/formats).  One origin each, labelled with the
;;; node_modules path segment they unpack to.
(define %gcloud-mcp-node-deps
  (list (list "ajv" "8.20.0"
              "1cz7yr42yf4kb0znhwyxslqrxqcr2j5z0538zdgcrf5vjflb7w5j")
        (list "ajv-formats" "3.0.1"
              "1idca2hn65drqp1bc4v696bqvnv3x08nj1lrj791yf37sc7rimpl")
        (list "fast-deep-equal" "3.1.3"
              "13vvwib6za4zh7054n3fg86y127ig3jb0djqz31qsqr71yca06dh")
        (list "fast-uri" "3.1.9"
              "0ppfm5ljwmjah3mkigahq7s14mvzc83fhf5dngksl40invvnfnjg")
        (list "json-schema-traverse" "1.0.0"
              "08cvg5wysj4r0ax2lvhx7j74l7da8w75klz5pmsc57zj5mi24ch2")
        (list "require-from-string" "2.0.2"
              "10ldp2bzb86czf47kmvirn9x2976yh6g0my7l1spg3whcm4llsfb")))

(define (%gcloud-mcp-origin name version digest)
  (origin
    (method url-fetch)
    (uri (string-append "https://registry.npmjs.org/"
                        name
                        "/-/"
                        name
                        "-"
                        version
                        ".tgz"))
    (sha256 (base32 digest))))

(define %gcloud-mcp-node-inputs
  (map (lambda (spec)
         (match spec
           ((name version digest)
            (list name
                  (%gcloud-mcp-origin name version digest)))))
       %gcloud-mcp-node-deps))

(define-public node-google-cloud-mcp
  (package
    (name "node-google-cloud-mcp")
    (version %gcloud-mcp-version)
    (source
     %gcloud-mcp-source)
    (build-system copy-build-system)
    (supported-systems '("x86_64-linux"))
    (arguments
     (list
      #:validate-runpath? #f ;no ELF here at all
      #:strip-binaries? #f
      ;; The npm tarball's package/ prefix lands at lib/node_modules/
      ;; @google-cloud/gcloud-mcp; the vendored externals unpack next to it
      ;; as node_modules siblings, which is where the bundle's require()
      ;; calls resolve them.
      #:install-plan
      #~'(("package" "lib/node_modules/@google-cloud/gcloud-mcp"))
      #:phases
      #~(begin
          (use-modules (srfi srfi-1)
                       (srfi srfi-13)
                       (ice-9 match)
                       (ice-9 popen)
                       (ice-9 rdelim))
          (modify-phases %standard-phases
            (add-after 'install 'unpack-node-deps
              (lambda* (#:key inputs outputs #:allow-other-keys)
                (let ((node-modules (string-append (assoc-ref outputs "out")
                                                   "/lib/node_modules")))
                  ;; tar and gzip are standard implicit inputs of the
                  ;; build system, so plain invoke reaches them.
                  (for-each (lambda (label)
                              (let ((dest (string-append node-modules "/"
                                                         label)))
                                (mkdir-p dest)
                                (invoke "tar"
                                        "xzf"
                                        (assoc-ref inputs label)
                                        "-C"
                                        dest
                                        "--strip-components=1")))
                            '("ajv" "ajv-formats" "fast-deep-equal" "fast-uri"
                              "json-schema-traverse" "require-from-string")))))
            (add-after 'unpack-node-deps 'make-wrapper
              (lambda* (#:key inputs outputs #:allow-other-keys)
                (let* ((out (assoc-ref outputs "out"))
                       (bash (string-append (assoc-ref inputs "bash-minimal")
                                            "/bin/bash"))
                       (node (string-append (assoc-ref inputs "node")
                                            "/bin/node"))
                       (gcloud (string-append (assoc-ref inputs
                                                         "google-cloud-sdk")
                                              "/bin"))
                       (payload (string-append out
                                 "/lib/node_modules/@google-cloud/"
                                 "gcloud-mcp/dist/bundle.js"))
                       (wrapper (string-append out "/bin/gcloud-mcp")))
                  ;; The server execs `gcloud' off PATH (measured: without
                  ;; it, startup dies with "gcloud executable not found"),
                  ;; so the wrapper puts google-cloud-sdk's bin there --
                  ;; the zcode-bin wrapper's PATH treatment.
                  (mkdir-p (string-append out "/bin"))
                  (call-with-output-file wrapper
                    (lambda (port)
                      (format port
                              (string-append "#!~a\n"
                                             "export PATH=~a${PATH:+:$PATH}\n"
                                             "exec ~a ~a \"$@\"\n")
                              bash
                              gcloud
                              node
                              payload)))
                  (chmod wrapper #o555))))
            (add-after 'make-wrapper 'check-version
              (lambda* (#:key outputs #:allow-other-keys)
                ;; FATAL: the build dies unless the assembled tree answers
                ;; the pinned version.  Measured behaviour of this exact
                ;; pin: `gcloud-mcp --version' prints the bare version and
                ;; exits 0 (only starting the server, not --version,
                ;; needs gcloud on PATH).
                (let* ((mcp (string-append (assoc-ref outputs "out")
                                           "/bin/gcloud-mcp"))
                       (expected #$%gcloud-mcp-version)
                       (port (open-pipe* OPEN_READ mcp "--version"))
                       (line (read-line port))
                       (status (close-pipe port))
                       (answer (if (string? line)
                                   (string-trim-both line) "")))
                  (unless (and (zero? status)
                               (string=? answer expected))
                    (error
                     "gcloud-mcp --version does not answer the pinned version"
                     (list 'exit
                           status
                           'stdout
                           line
                           'expected
                           expected)))
                  (format #t "gcloud-mcp --version answered: ~a~%" line))))))))
    (inputs (list bash-minimal node google-cloud-sdk))
    (native-inputs %gcloud-mcp-node-inputs)
    (home-page "https://github.com/googleapis/gcloud-mcp")
    (synopsis "Google Cloud's official Model Context Protocol server")
    (description
     "The @code{gcloud-mcp} server exposes Google Cloud to MCP clients:
an agent can audit projects, deployments, services and IAM, and drive
@code{gcloud} itself, through the Model Context Protocol instead of
screenshots or a browser.  This package assembles the
@code{@google-cloud/gcloud-mcp} npm release -- an esbuild bundle that
already embeds the MCP SDK, yargs and zod -- with the six registry
tarballs its
bundle still requires at runtime (ajv, ajv-formats and their dependencies),
reproducing @code{npm install -g} offline, and wraps it so @code{gcloud}
from @code{google-cloud-sdk} is on its PATH.  Run it with
@code{gcloud-mcp init <agent>} to register it with an agent, or point an
MCP client at the command directly; authentication reuses @code{gcloud}'s
(@code{gcloud auth application-default login}).")
    (license license:asl2.0)))

;;; google-tools.scm ends here
