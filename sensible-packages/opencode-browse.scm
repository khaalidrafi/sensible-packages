;;; sensible-packages --- opencode-browse: Anomaly's Browse, the real-browser
;;; companion for AI agents (vendor binary).
;;; Commentary:
;;;
;;; Browse (https://opencode.ai/product/browse, source at
;;; https://github.com/anomalyco/browse) is the `browse' CLI from Anomaly,
;;; the makers of OpenCode: an MCP server and relay for the `browse'
;;; Chromium extension that lets an AI agent use YOUR real browser -- open
;;; tabs with your logins, hand logins and 2FA prompts back to you, take
;;; screenshots, record tabs -- and, in beta, speaks to Firefox-family
;;; browsers via WebDriver BiDi.
;;;
;;; Upstream's npm package `@opencode/browse' is only a Node dispatcher
;;; script: it finds and execs the platform binary shipped as the
;;; optionalDependency `@opencode/browse-linux-x64'.  This module
;;; deliberately skips the dispatcher (packaging it would drag a Node in
;;; for a job exec already does) and installs the native binary from the
;;; platform tarball directly -- the same choice opencode2-bin and devin-bin
;;; make for the same reason.  The tarball carries the usual npm `package/'
;;; prefix; its payload is `package/bin/browse', a stripped ELF 64-bit
;;; x86-64 PIE.
;;;
;;; NO AVX2 trap, unlike opencode2-bin: this is a plain Rust baseline
;;; build.  `readelf -n' shows no x86 ISA property note at all, so the one
;;; binary upstream publishes runs on the Owner's pre-Haswell Celeron
;;; N2815 (no AVX2); there is no baseline variant because none is needed.
;;;
;;; `readelf -d' reports only libm, libc, libpthread and libdl -- every
;;; one of them glibc's -- so unlike opencode2-bin there is no gcc
;;; libstdc++ input and the wrapper below needs no LD_LIBRARY_PATH
;;; (opencode2-bin's Bun dlopens native modules that pull in
;;; libgcc_s/libstdc++; this binary dlopens nothing).  What it does share
;;; with opencode2-bin is the interpreter problem: the kernel resolves
;;; PT_INTERP=/lib64/ld-linux-x86-64.so.2 by literal path before ld.so
;;; runs, and that path does not exist on Guix, so patchelf rewrites it
;;; to the store glibc loader.  An rpath is deliberately NOT set: with
;;; NEEDED this thin, the store loader resolves everything in its own
;;; glibc output (the lightpanda-bin reasoning).
;;;
;;; `browse install' is a RUNTIME setup command -- it installs the
;;; browser extension and adds the MCP server entry to the user's agent
;;; configs -- and is never run at build time.  What the build does run
;;; is the pinned-version smoke: `browse --version' must answer exactly
;;; the packaged version or the derivation dies, the devin-bin precedent.
;;;
;;; Code:

(define-module (sensible-packages opencode-browse)
  #:use-module (guix gexp)
  #:use-module (guix packages)
  #:use-module (guix base32)
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module (guix download)
  #:use-module (guix build-system copy)
  #:use-module (gnu packages base)
  #:use-module (gnu packages bash)
  #:use-module (gnu packages elf))

(define %opencode-browse-version
  "0.4.0")

(define %opencode-browse-source
  (origin
    (method url-fetch)
    ;; The platform release of `@opencode/browse-linux-x64', not the
    ;; dispatcher package `@opencode/browse' itself: the npm wrapper
    ;; exists only to find and exec this binary.
    (uri (string-append
          "https://registry.npmjs.org/@opencode/browse-linux-x64/-/"
          "browse-linux-x64-" %opencode-browse-version ".tgz"))
    (sha256 (base32 "11hraafqynmzvfznz08cjg2z4ndix99pqps0k9612a2lm1k456vz"))))

(define-public opencode-browse-bin
  (package
    (name "opencode-browse-bin")
    (version %opencode-browse-version)
    (source
     %opencode-browse-source)
    (build-system copy-build-system)
    (supported-systems '("x86_64-linux"))
    (arguments
     (list
      ;; Vendor ELF: interpreter-only patching below, and upstream ships
      ;; it stripped already.
      #:validate-runpath? #f
      #:strip-binaries? #f
      ;; copy-build-system's default unpack is gnu-build-system's: it
      ;; extracts the tarball and then chdirs into the first
      ;; subdirectory (the npm `package/' prefix), so the plan's paths
      ;; are relative to package/.  The binary lands at
      ;; lib/opencode-browse/browse (the devin-bin payload shape) and
      ;; the MIT notice under share/doc.
      #:install-plan
      #~'(("bin" "lib/opencode-browse")
          ("LICENSE" "share/doc/opencode-browse/LICENSE"))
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
                                              "/lib/opencode-browse/browse"))
                       (patchelf (string-append (assoc-ref inputs "patchelf")
                                                "/bin/patchelf"))
                       (loader (string-append (assoc-ref inputs "libc")
                                              "/lib/ld-linux-x86-64.so.2")))
                  ;; The kernel resolves PT_INTERP=/lib64/ld-linux-x86-64.so.2
                  ;; by literal path before ld.so runs, and that path does
                  ;; not exist on Guix, so the interpreter is rewritten in
                  ;; the binary itself -- the opencode2-bin treatment.
                  ;; NEEDED is glibc-only (libm, libc, libpthread, libdl),
                  ;; so no rpath is set: the store loader resolves every
                  ;; soname in its own glibc output, the lightpanda-bin
                  ;; reasoning.
                  (invoke patchelf "--set-interpreter" loader binary))))
            (add-after 'patch-elf 'make-wrapper
              (lambda* (#:key inputs outputs #:allow-other-keys)
                (let* ((out (assoc-ref outputs "out"))
                       (bash (string-append (assoc-ref inputs "bash-minimal")
                                            "/bin/bash"))
                       (payload (string-append out
                                               "/lib/opencode-browse/browse"))
                       (wrapper (string-append out "/bin/browse")))
                  ;; A script, not a symlink: a symlink cannot add
                  ;; arguments, and the day this wrapper needs a flag the
                  ;; insertion point must already exist (the devin-bin and
                  ;; autoclaw-bin precedent).  NEEDED is glibc-only and the
                  ;; binary dlopens nothing, so unlike opencode2-bin's
                  ;; wrapper there is no LD_LIBRARY_PATH to export -- the
                  ;; patched binary needs only exec.
                  (mkdir-p (string-append out "/bin"))
                  (call-with-output-file wrapper
                    (lambda (port)
                      (format port "#!~a\nexec ~a \"$@\"\n" bash payload)))
                  (chmod wrapper #o555)
                  ;; Explicit aliases for upstream's own npm bin names
                  ;; (`opencode-browser' and `opencode-browser-cli' both
                  ;; install the same binary), the way opencode2-bin
                  ;; installs `opencode2' and `opencode-v2' as copies of
                  ;; its wrapper.
                  (for-each (lambda (alias)
                              (copy-file wrapper alias)
                              (chmod alias #o555))
                            (map (lambda (name)
                                   (string-append out "/bin/" name))
                                 (list "opencode-browser"
                                       "opencode-browser-cli"))))))
            (add-after 'make-wrapper 'check-version
              (lambda* (#:key outputs #:allow-other-keys)
                ;; FATAL: the build dies unless the installed command
                ;; answers the pinned version -- a wrong-binary output can
                ;; never silently pass.  Measured behaviour of this exact
                ;; pin: `browse --version' prints the bare version string
                ;; and exits 0.
                (let* ((browse (string-append (assoc-ref outputs "out")
                                              "/bin/browse"))
                       (expected #$%opencode-browse-version)
                       (port (open-pipe* OPEN_READ browse "--version"))
                       (line (read-line port))
                       (status (close-pipe port))
                       (answer (if (string? line)
                                   (string-trim-both line) "")))
                  (unless (and (zero? status)
                               (string=? answer expected))
                    (error
                     "browse --version does not answer the pinned version"
                     (list 'exit
                           status
                           'stdout
                           line
                           'expected
                           expected)))
                  (format #t "browse --version answered: ~a~%" line))))))))
    ;; glibc for the store loader path patchelf installs in the binary;
    ;; patchelf to install it.  bash-minimal is the wrapper's interpreter.
    (native-inputs (list patchelf glibc))
    (inputs (list bash-minimal))
    (home-page "https://opencode.ai/product/browse")
    (synopsis "Browse, the real-browser companion for AI agents (prebuilt)")
    (description
     "Browse, from Anomaly (the makers of OpenCode), is the @code{browse}
CLI: an MCP server and relay for the @code{browse} Chromium extension
that lets an AI agent use your real browser -- opening tabs with your
logins and sessions, handing logins and 2FA prompts back to you, taking
screenshots and recording tabs.  It can also talk to Firefox-family
browsers via WebDriver BiDi (beta).  This package installs the
upstream-published prebuilt Linux x86_64 binary from the
@code{@@opencode/browse-linux-x64} npm platform release; the npm wrapper
package's Node dispatcher is deliberately skipped.  The ELF interpreter
is patched for the Guix store; the binary needs nothing beyond glibc.
The command installs as @code{browse} (plus the @code{opencode-browser}
and @code{opencode-browser-cli} aliases upstream's npm package
provides).  After installing, run @code{browse install} to set up the
browser extension and add the MCP server entry to your agents' configs;
that is a runtime setup command, never run at build time.")
    (license license:expat)))

;;; opencode-browse.scm ends here
