;;; clasp's npm dependency tree, generated at packaging time; do not edit.
;;;
;;; One row per tarball npm installs for @google/clasp on linux-x64:
;;;   (npm-name version sha256 install-path)
;;; INSTALL-PATH is relative to the package directory and is also where npm
;;; would unpack it, nested node_modules included.  To refresh this file
;;; after bumping clasp: extract the new tarball, run
;;;   npm install --package-lock-only --ignore-scripts --no-audit --no-fund
;;; in it, keep the packages whose os/cpu/libc fields still match linux-x64,
;;; hash every remaining registry tarball with `guix hash -f nix-base32', and
;;; emit one row per package at the install path the lockfile names.

(define-module (sensible-packages clasp-modules)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix base32)
  #:use-module (ice-9 match)
  #:export (%clasp-node-modules %clasp-node-bin-links %clasp-node-inputs
            %clasp-node-install-plan clasp-npm-origin clasp-input-name))

(define (clasp-npm-origin name version digest)
  "Return the origin of npm package NAME at VERSION as a tarball, where
DIGEST is the base-32 sha256 of the tarball.

These origins are used as build inputs, so each one only downloads and
verifies; the clasp build unpacks them into its node_modules tree."
  ;; Scoped packages live under /@scope/ but their file name drops the scope:
  ;; @noble/hashes is served as /@noble/hashes/-/hashes-<version>.tgz.
  (let* ((parts (string-split name #\/))
         (scoped (string-prefix? "@" name))
         (scope (and scoped (car parts)))
         (base (if scoped (cadr parts) name)))
    (origin
      (method url-fetch)
      (uri (string-append "https://registry.npmjs.org/"
                          (if scoped (string-append scope "/") "")
                          base "/-/" base "-" version ".tgz"))
      (sha256 (base32 digest)))))

(define (clasp-input-name install-path)
  "Return the build-input name under which the tarball that belongs at
INSTALL-PATH is handed to the build.  Install paths are unique, so
sanitising one identifies the dependency it holds:
\"node_modules/@google/clasp\" becomes \"node-modules-google-clasp\"."
  (list->string
   (map (lambda (c) (if (or (char=? c #\/) (char=? c #\@) (char=? c #\_))
                        #\-
                        c))
        (string->list install-path))))

(define %clasp-node-modules
  (list
   (list "@babel/code-frame" "7.29.17"
         "1kd5vx5nc3zpwrlfp2jag4ld57nq5dwj4fpl3mrjy1wvqi6zgy1g"
         "node_modules/@babel/code-frame")
   (list "@babel/helper-validator-identifier" "7.29.17"
         "1511hh6g9jzqgwb3qy8f27b1806ja3pipldzsbn9mz3b8cfadyvk"
         "node_modules/@babel/helper-validator-identifier")
   (list "@formatjs/fast-memoize" "3.1.7"
         "00hshbv23vv6rfzqh4wynmg6xv4b7mxd947wfhbz6pvza6f9bhf3"
         "node_modules/@formatjs/fast-memoize")
   (list "@formatjs/icu-messageformat-parser" "3.5.18"
         "158q6irxf2jl1c431rhlys7gfqdwahrpaljksgakr879b91pnf82"
         "node_modules/@formatjs/icu-messageformat-parser")
   (list "@formatjs/icu-skeleton-parser" "2.1.11"
         "1fidj3hd4w9nxiwsmlwxh8krp7a87brcm40j26xfz3divp4brlsi"
         "node_modules/@formatjs/icu-skeleton-parser")
   (list "@formatjs/intl" "4.2.1"
         "01snj9bwfx4a6ghh4mxdp2jjar11gsryx69c244s3zwskp7ivaf7"
         "node_modules/@formatjs/intl")
   (list "@hono/node-server" "2.1.11"
         "1k74frsxhiyy1gk12v2qfm3qh8y030cmsd2395caf8hjrpc1sg9b"
         "node_modules/@hono/node-server")
   (list "@inquirer/ansi" "1.0.2"
         "1v4b34yjyla900yshvh3jvnvhbsf35rcbdjsgn0n8gyljqyfmx2f"
         "node_modules/@inquirer/ansi")
   (list "@inquirer/checkbox" "4.3.2"
         "0i7gz0fp3knjivggln0ykws2910av82j9kvlf1mshxb1i223qf30"
         "node_modules/@inquirer/checkbox")
   (list "@inquirer/confirm" "5.1.21"
         "1kfczfh9xkipk3smylbp1dbhl101s4sykddmkzkxhc6vxs594lzl"
         "node_modules/@inquirer/confirm")
   (list "@inquirer/core" "10.3.2"
         "1kh98ns7ppficg4ixhf1ch3kn8m3mbjvxl0vb1jbqy9gvlvzpx6x"
         "node_modules/@inquirer/core")
   (list "@inquirer/editor" "4.2.23"
         "1jgbaqc7xhg9scxnn4wgxkyfdfjgyiswjxg1alivll5209wkcqd6"
         "node_modules/@inquirer/editor")
   (list "@inquirer/expand" "4.0.23"
         "0h61smcfv82qvc6r47xnz709473hy3ziq7x655i1sp9r2saykr6w"
         "node_modules/@inquirer/expand")
   (list "@inquirer/external-editor" "1.0.3"
         "1cldcbzbpprf54lqk4cy4f559xp7rzsplfgc5g33lg3jqw8zx23g"
         "node_modules/@inquirer/external-editor")
   (list "@inquirer/figures" "1.0.15"
         "01if7dqwqwia59fbxkv5129dzwgwd1p9104fix4xwwz2z3d94nw4"
         "node_modules/@inquirer/figures")
   (list "@inquirer/input" "4.3.1"
         "0rjbf2yxbgiwpj5j9lvffasbnnv60pl35mnxpgzc0vwp87i4qcx5"
         "node_modules/@inquirer/input")
   (list "@inquirer/number" "3.0.23"
         "11kq8317akivaqg8vlnns241iksdqmm6vhpm8ah1lxqyfml6wsdl"
         "node_modules/@inquirer/number")
   (list "@inquirer/password" "4.0.23"
         "1v0ibg53vnwmbkjnznfyn4nykiqv1l5ryx26pl15wjrins3finbg"
         "node_modules/@inquirer/password")
   (list "@inquirer/prompts" "7.10.1"
         "1pg1327pi51s33sirbns55av3jm3wkp511x6l4p7cxjid7av7sp1"
         "node_modules/@inquirer/prompts")
   (list "@inquirer/rawlist" "4.1.11"
         "1nq15bbzpm4198n78ipa74cz3l0imx5l61l3gvjns29859z226fy"
         "node_modules/@inquirer/rawlist")
   (list "@inquirer/search" "3.2.2"
         "055ba029ccnmj1qvfafdmwdb6zxyrjhhzzfv21sicqc59lp4d4qr"
         "node_modules/@inquirer/search")
   (list "@inquirer/select" "4.4.2"
         "0p89x5yzzdnnvilk4gfwqggqfkrmraqfn99xc1g8xaxkkwi34n8b"
         "node_modules/@inquirer/select")
   (list "@inquirer/type" "3.0.10"
         "0z0rlpkc8ya87wpf405znfw6fx3nkll2y1pp7wk9yb2kwrnwd86i"
         "node_modules/@inquirer/type")
   (list "@isaacs/cliui" "8.0.2"
         "1hp481vmgcbn91byd6iyrf2qm0a2wyb9qg127jkhknq9zil3rbim"
         "node_modules/@isaacs/cliui")
   (list "emoji-regex" "9.2.2"
         "0zmfcyy2d2ki43dakckq4h649q8w4jiyl0b5lc6bsfmjh3x8viqx"
         "node_modules/@isaacs/cliui/node_modules/emoji-regex")
   (list "string-width" "5.1.2"
         "0dzl2ih475g7rdyvxfcmmbfhiz29yx5zg4nfbn1a12nbpnhi22a1"
         "node_modules/@isaacs/cliui/node_modules/string-width")
   (list "wrap-ansi" "8.1.0"
         "0vdcnhg24yfbwnp0xxgpnzafn018bhh7s2yff5fyr3f2pabjn6zp"
         "node_modules/@isaacs/cliui/node_modules/wrap-ansi")
   (list "@modelcontextprotocol/sdk" "1.32.2"
         "1vqrzvj741nxnwwxxpf586d6rx7k780w8q5yv47pr4xpli9jbmdq"
         "node_modules/@modelcontextprotocol/sdk")
   (list "@pkgjs/parseargs" "0.11.0"
         "09bl6v1rzka8w6ivyzq1i9qbhv4nlkg2ylhnhpgw0aswgznmkcan"
         "node_modules/@pkgjs/parseargs")
   (list "@types/mute-stream" "0.0.1"
         "15ldxpd13s1ns47gkdip51xcmp8rnqwipq2ll08697xlwwbpyklg"
         "node_modules/@types/mute-stream")
   (list "@types/node" "22.20.8"
         "1qkz3xmy2xfw9xcd9xdpc68apzq0f5845dixhpmp9ldzyd5ls97v"
         "node_modules/@types/node")
   (list "@types/normalize-package-data" "2.4.4"
         "0ayzkxhaxra261nlqphqyajx5773rbssi70x1bkhy7wvcwidfbp7"
         "node_modules/@types/normalize-package-data")
   (list "@types/wrap-ansi" "3.0.0"
         "0v810gyc1x7c0a479r5nfzw56y8j5z79nb81jh0izmhak1233x3x"
         "node_modules/@types/wrap-ansi")
   (list "accepts" "2.0.0"
         "0hi56wcavwsv8s4mpvks7gywmjdiqcqa0a91vga8rpw8gmgr2g8p"
         "node_modules/accepts")
   (list "agent-base" "7.1.4"
         "0zmmkk3xhnkwb6djnvri7zyxllsdz5aa5w83x7afi959d0badm3x"
         "node_modules/agent-base")
   (list "ajv" "8.20.0"
         "1cz7yr42yf4kb0znhwyxslqrxqcr2j5z0538zdgcrf5vjflb7w5j"
         "node_modules/ajv")
   (list "ajv-formats" "3.0.1"
         "1idca2hn65drqp1bc4v696bqvnv3x08nj1lrj791yf37sc7rimpl"
         "node_modules/ajv-formats")
   (list "ansi-escapes" "4.3.2"
         "04q7gsp5223nsak4qngcy2ldlzsrpwj9645898fav8lr4zqhla24"
         "node_modules/ansi-escapes")
   (list "type-fest" "0.21.3"
         "1lgxx43v2bklf98x4n0wal6pmkxwjcsbr7jcskg7lhwcpgqxfp0k"
         "node_modules/ansi-escapes/node_modules/type-fest")
   (list "ansi-regex" "6.6.0"
         "0fqcsf8rlyakp7c6s66f89jacxv2c73fk45yd0rrc7qn0byqdcyz"
         "node_modules/ansi-regex")
   (list "ansi-styles" "6.2.3"
         "06wihdisbyp9ryhmf4ck0lrrbckp6lax1b0087ix99fp718wyfg9"
         "node_modules/ansi-styles")
   (list "array-find-index" "1.0.2"
         "1iiv44clp2il3waph7vaz5b7jd81jcbq2jh022wkm1pq1aw6rsh5"
         "node_modules/array-find-index")
   (list "balanced-match" "1.0.2"
         "1hdwrr7qqb37plj7962xbwjx1jvjz7ahl7iqrwh82yhcvnmzfm6q"
         "node_modules/balanced-match")
   (list "base64-js" "1.5.1"
         "118a46skxnrgx5bdd68ny9xxjcvyb7b1clj2hf82d196nm2skdxi"
         "node_modules/base64-js")
   (list "bignumber.js" "9.3.1"
         "10ifa4ic5in9v44xgafclh1fxi5py4pyvamdp56gcrhf57m47agm"
         "node_modules/bignumber.js")
   (list "body-parser" "2.4.0"
         "0mr3gfqi9qy13r7qacrgrj04kd9j8syxzs7y89cvva0hjzf24viz"
         "node_modules/body-parser")
   (list "content-type" "2.1.0"
         "0n6pa2s08s6fibxay10y4lk5sb2bw32l5a9s4vfrcypqvpjqx827"
         "node_modules/body-parser/node_modules/content-type")
   (list "brace-expansion" "2.1.8"
         "0nmbqw2rcqrplznz4f2lkis5586ma9smcv46zrwjvndndkzfj9pb"
         "node_modules/brace-expansion")
   (list "braces" "3.0.3"
         "1z2g963jjb92ky7xmcj53lhgyc709vgsf98lidbb8h465j38xl8w"
         "node_modules/braces")
   (list "buffer-equal-constant-time" "1.0.1"
         "0np7kzq65a7yvs7ch5vrhm6i9ayv7v3lqspdaiw3w422wdcm2icg"
         "node_modules/buffer-equal-constant-time")
   (list "bundle-name" "4.1.1"
         "1nink3irr7aaw9yrrpkb5mzkaw7yzgiyf968h2iq2ss5px9hs47n"
         "node_modules/bundle-name")
   (list "bytes" "3.1.2"
         "10f5wgg4izi14lc425v7ljr1ayk28ycdjckfxpm4bnj0bankfpl3"
         "node_modules/bytes")
   (list "call-bind-apply-helpers" "1.0.2"
         "0b3xqfkmcxhancq8h4cd3282ryg9h5rnf2h2530zbvdbvgwrygh7"
         "node_modules/call-bind-apply-helpers")
   (list "call-bound" "1.0.4"
         "0cmxdglg3lrrz7apqgvqbkd57jicr98fxwhi92rvkwgd5x4ny21j"
         "node_modules/call-bound")
   (list "chalk" "5.6.2"
         "1zagawvlzqw1xwp9hzs0bh1dh9w297aj53qcnsfkpal3lhapg5cl"
         "node_modules/chalk")
   (list "chardet" "2.2.0"
         "023x01yxx0ypkgikbq345xsmk8g9nj54hqz3zs6yi0nirkghzm2f"
         "node_modules/chardet")
   (list "chokidar" "4.0.3"
         "12c3hr28bai0n50vxm73fc365i0l900jfwxylwrwvhhlsflrv8k1"
         "node_modules/chokidar")
   (list "cli-cursor" "5.0.0"
         "1mcg9327p0yk34gbb8wwpay12ys223rjb6iiqh1mc0rhrf2gyxi5"
         "node_modules/cli-cursor")
   (list "cli-spinners" "2.9.2"
         "135l0bd57jgzjnkf3frpj32ya2rzynr95fz9qsbi4yxwvr74rhj6"
         "node_modules/cli-spinners")
   (list "cli-truncate" "4.0.0"
         "08myz2n2na1z5xhr8b0n5hyzgpadqwdc9l9zmcziax34vh1klfi9"
         "node_modules/cli-truncate")
   (list "cli-width" "4.1.0"
         "1yvzami87nskrakdml9biflyy1hkf3njswg0wd89j5hb1r91ys0p"
         "node_modules/cli-width")
   (list "color-convert" "2.0.1"
         "1qbw9rwfzcp7y0cpa8gmwlj7ccycf9pwn15zvf2s06f070ss83wj"
         "node_modules/color-convert")
   (list "color-name" "1.1.4"
         "020p7x7k8rlph38lhsqpqvkx0b70lzlmk6mgal9r9sz8c527qysh"
         "node_modules/color-name")
   (list "commander" "13.1.0"
         "0al26hpacjd8ik4wr63x95wqh92f0sgpmkzyhrnnsv9khni3nw6m"
         "node_modules/commander")
   (list "content-disposition" "2.0.1"
         "1b7as4vyv516f65vcfvlvp8bm3r70kv1ws6v8crinzk2p2k1bf5r"
         "node_modules/content-disposition")
   (list "content-type" "1.0.5"
         "1j0jpnlxjrdpbnq7s1h1xga2n8562j5g6612f7fl40jz82cd0cdc"
         "node_modules/content-type")
   (list "cookie" "0.7.2"
         "084ymsdgqj3jc00gh39cbfbmh1vval1wy2ifd88hlqqw4pw61cbn"
         "node_modules/cookie")
   (list "cookie-signature" "1.2.2"
         "1lsk6l4501i1sil49gdwdkaj0nzr5asm5ybx1ppn17i93jpvlasd"
         "node_modules/cookie-signature")
   (list "cors" "2.8.6"
         "1zy1q5b9ny116yfmsr8vr1c9srklrns558iq28780h3i74j2291j"
         "node_modules/cors")
   (list "cross-spawn" "7.1.2"
         "00f1cipnj5w6kf3q2qziv4gaq5w2h16kqq33ml62ahrqxwx5a404"
         "node_modules/cross-spawn")
   (list "currently-unhandled" "0.4.1"
         "07fn2vm6wadzvzc75q06ws8n72vkgyyhfscn97xsm3dkfggvq80w"
         "node_modules/currently-unhandled")
   (list "data-uri-to-buffer" "4.0.1"
         "18a22rwk14m78xxhh8kkqkhp9651ghpy3xrgavxjj2sxfwdjnx55"
         "node_modules/data-uri-to-buffer")
   (list "debug" "4.4.3"
         "19z48fpic8jbb2833gh3bviylzp9512i2dsqhxd91s3fjjfarhc9"
         "node_modules/debug")
   (list "default-browser" "5.5.1"
         "09myy4lzx9mr19yr5vl3c5kazvmahpnz3mnxf2l4ddv5a0c9f692"
         "node_modules/default-browser")
   (list "default-browser-id" "5.0.1"
         "0ablblhrzy81aixklbvdvq5fzdybh33q1086vkk0sq8bv7hgp51w"
         "node_modules/default-browser-id")
   (list "define-lazy-prop" "3.0.0"
         "1da99k4vnnn9bxpgjniai8248bcf4w9cwyn7p3wlzii9l9kzxsdv"
         "node_modules/define-lazy-prop")
   (list "depd" "2.0.0"
         "19yl2piwl0ci2lvn5j5sk0z4nbldj6apsrqds3ql2d09aqh8m998"
         "node_modules/depd")
   (list "dunder-proto" "1.0.1"
         "1nyg4r9qjc33kmgixdi5xpb0qsjivy2dcn8wjbwhvhc2ihi444zd"
         "node_modules/dunder-proto")
   (list "eastasianwidth" "0.2.0"
         "09scd6l5al78hmhgims39mmrldjlwnjd2yny1679y7x7plms3kzc"
         "node_modules/eastasianwidth")
   (list "ecdsa-sig-formatter" "1.0.11"
         "1zj8r1gp6vg3as5d0qs2qsycn0qwwkjaaj5n7cn7f514zx6vjz28"
         "node_modules/ecdsa-sig-formatter")
   (list "ee-first" "1.1.1"
         "175r500n567a04qmswzw5hkgdnika3dvn63n284jlar2gvmyhj2i"
         "node_modules/ee-first")
   (list "emoji-regex" "10.6.0"
         "10grry6fs4mgixgbb778469vi523cli0vvp0xj10iww60m6fah4z"
         "node_modules/emoji-regex")
   (list "encodeurl" "2.0.3"
         "1kv37a6g1v1x0rcqq69433g3pwc0p83s1rznx42bjn6m3p9bggh3"
         "node_modules/encodeurl")
   (list "es-define-property" "1.0.1"
         "1xw50gnqd3d7nyfcl5a5lzrhxa0sjq7qyzaw1n5hld1166qvi1jr"
         "node_modules/es-define-property")
   (list "es-errors" "1.3.0"
         "14q935xgv4cblmy8lk3brx4ypwxpgrid77r1lfnbilsbbg1x2kfi"
         "node_modules/es-errors")
   (list "es-object-atoms" "1.1.2"
         "1w0s8953nsbyy76ix998vqck9qdmza43rc4jji5mpijiczgwb5gj"
         "node_modules/es-object-atoms")
   (list "escape-html" "1.0.3"
         "0rh35dvab1wbp87dy1m6rynbcb9rbs5kry7jk17ixyxx7if1a0d1"
         "node_modules/escape-html")
   (list "escape-string-regexp" "5.0.0"
         "1ri87l4by2953xhr1n5v3wszh0m5hkjndmr7rhp8aaxax2pn5dn8"
         "node_modules/escape-string-regexp")
   (list "etag" "1.8.1"
         "1bqgznlsrqcmxnhmnqkhwzcrqfaalxmfxzly1ikaplkkm5w6ragn"
         "node_modules/etag")
   (list "eventsource" "3.0.7"
         "14hw12k1s7h7bdh5x7sdlx4ic9p4dw6mb7ppbafb6nbf36xx8qkw"
         "node_modules/eventsource")
   (list "eventsource-parser" "3.1.1"
         "1v9niv3704fq0s4l1dpkp2zxncpb9i0p6gny8yn7dspcdk5a1824"
         "node_modules/eventsource-parser")
   (list "express" "5.3.0"
         "0c4rg7xfh6hc26q01dzkd70mirlijb5r7p8xbwlr7hvdwfchsib2"
         "node_modules/express")
   (list "express-rate-limit" "8.7.6"
         "1zbc33rk4sy17723i6k9nyxc79pkhpa81195d9lpcmynssrwjmwh"
         "node_modules/express-rate-limit")
   (list "content-type" "2.1.0"
         "0n6pa2s08s6fibxay10y4lk5sb2bw32l5a9s4vfrcypqvpjqx827"
         "node_modules/express/node_modules/content-type")
   (list "extend" "3.0.2"
         "1ckjrzapv4awrafybcvq3n5rcqm6ljswfdx97wibl355zaqd148x"
         "node_modules/extend")
   (list "fast-deep-equal" "3.1.3"
         "13vvwib6za4zh7054n3fg86y127ig3jb0djqz31qsqr71yca06dh"
         "node_modules/fast-deep-equal")
   (list "fast-uri" "3.1.9"
         "0ppfm5ljwmjah3mkigahq7s14mvzc83fhf5dngksl40invvnfnjg"
         "node_modules/fast-uri")
   (list "fdir" "6.5.0"
         "0pin1ngw51v3z7q8gs4q84bwwcw3pdyh29jk8351yahyygcxq794"
         "node_modules/fdir")
   (list "fetch-blob" "3.2.0"
         "0lhcwk678vgadhilyfjmx5im77y55c52i37080icwzwplic0vgsa"
         "node_modules/fetch-blob")
   (list "figures" "5.0.0"
         "1fhb70512cf4fl8c1hs5a6shw741gl0j7jhw11lcabg03j6n5ygn"
         "node_modules/figures")
   (list "fill-range" "7.1.1"
         "0g2r4zadicii5gfp9x5g0mimkyfqyvi8a9xnyqy6j7fb8qs3lv0s"
         "node_modules/fill-range")
   (list "finalhandler" "2.1.1"
         "0wmqm14f4xd6gf6s6117sn0xgvx935bdcrxyidcv6856a7y9p512"
         "node_modules/finalhandler")
   (list "find-up" "7.0.0"
         "1c6sriqa19c5iaqcc2hr1li3ipann5yqs9wnacqvjb84vxzspz78"
         "node_modules/find-up")
   (list "find-up-simple" "1.0.1"
         "1ffgb6z8m7sy3261kpbyrbrxpigc7r97m55hcll2jrcxjzf7mxpd"
         "node_modules/find-up-simple")
   (list "foreground-child" "3.3.1"
         "0gk7q5awnicb8p2ad6i0m84vrw0vylda1x0vq2nrq12hn1dwm75g"
         "node_modules/foreground-child")
   (list "formdata-polyfill" "4.0.10"
         "1sc7hip8lwxbz2jg2k0snyqqwb4s8087kdj11zyz0cza710kpxqz"
         "node_modules/formdata-polyfill")
   (list "forwarded" "0.2.0"
         "168w8dhfqp12llh2w802dm3z1fcarsacsksyvdccnpxqbzlmsnlv"
         "node_modules/forwarded")
   (list "fresh" "2.0.0"
         "1mvs4wihlr6bw05h7q12771qrkwrssm26bk80ysv4qjzn1x3j25d"
         "node_modules/fresh")
   (list "function-bind" "1.1.2"
         "1ah7x13hmwwfslk72h2rs21c5vqnsxyzqifl2x7lb8823djh4i3h"
         "node_modules/function-bind")
   (list "fuzzy" "0.1.3"
         "122lqrns2q0fwas1gjbgwah0gwgizivy622ffwxi78lmxd6x9vy1"
         "node_modules/fuzzy")
   (list "gaxios" "7.3.1"
         "174rd4f5jpx4axq1n3vqdl64wfi5w9hx8nvjkhpwj4ah8cxlr723"
         "node_modules/gaxios")
   (list "gcp-metadata" "8.1.4"
         "1jrdfp6c1daiwvl7klcrlq3pjyjpjvnz08ybqnp0k4chkanl8fpg"
         "node_modules/gcp-metadata")
   (list "gaxios" "7.1.3"
         "12dv5k1izlszclz9xzb8rciiran8466s6jzmf6cb7pbqk9a1is9h"
         "node_modules/gcp-metadata/node_modules/gaxios")
   (list "google-logging-utils" "1.1.3"
         "1g8bjykjsax507xazrgsz23qspq2237c1hkgfaz98grk9q6ir4is"
         "node_modules/gcp-metadata/node_modules/google-logging-utils")
   (list "get-east-asian-width" "1.7.0"
         "0ddx1swy8r2kfn7ysmmx337j7k7s0pmkjwas0945iv1i8w4pn71p"
         "node_modules/get-east-asian-width")
   (list "get-intrinsic" "1.3.0"
         "0i05g3xvqgv16ss19k3jprfnkqsln2n4m7wgn3xldzh09vjjfbk6"
         "node_modules/get-intrinsic")
   (list "get-proto" "1.0.1"
         "1086swsp92367j7m6canvgf6zwghh0iqr9f2bwndh7qzzcmcab7b"
         "node_modules/get-proto")
   (list "glob" "10.5.0"
         "00h8dss5np41v0ciq00y5wcd6c9w044wvk6annx0i33cqswmrdqq"
         "node_modules/glob")
   (list "google-auth-library" "10.5.0"
         "022f5mp9dsq16vn7j4ii3maykgn33219hlridkq0k4kdy13jy8yy"
         "node_modules/google-auth-library")
   (list "google-logging-utils" "1.2.0"
         "1sm4gxjzk2s29p8plwnbn55qlgn6gzwpcbna2s795fnsf0y1ivh0"
         "node_modules/google-logging-utils")
   (list "googleapis" "176.0.0"
         "05jnfcs514ilqgj58i19bib6mcdmj5l7d35l1rkh8dd4ngvgmlg3"
         "node_modules/googleapis")
   (list "googleapis-common" "8.0.3"
         "1m4smq94r7nw9g9nhif29dblcfy44nl1d1n3p45knc2686l06fvy"
         "node_modules/googleapis-common")
   (list "gaxios" "7.1.3"
         "12dv5k1izlszclz9xzb8rciiran8466s6jzmf6cb7pbqk9a1is9h"
         "node_modules/googleapis-common/node_modules/gaxios")
   (list "google-logging-utils" "1.1.3"
         "1g8bjykjsax507xazrgsz23qspq2237c1hkgfaz98grk9q6ir4is"
         "node_modules/googleapis-common/node_modules/google-logging-utils")
   (list "gopd" "1.2.0"
         "10nskxn4cwbfd9i9nzy2r7pf0zm46j9z7dzvd0adr1fj9pgd0dnm"
         "node_modules/gopd")
   (list "gtoken" "8.0.0"
         "02phrblj99sqwd50a3rip7l2rxpnrkqs9w6qhqrync4js9chpms0"
         "node_modules/gtoken")
   (list "has-flag" "4.0.0"
         "1cdmvliwz8h02nwg0ipli0ydd1l82sz9s1m7bj5bn9yr24afp9vp"
         "node_modules/has-flag")
   (list "has-symbols" "1.1.0"
         "1ig7dbwgg0kbjg2wc7arp7a28g6l2rwc27lsvhnxzf185x9wfq24"
         "node_modules/has-symbols")
   (list "hasown" "2.0.4"
         "0k2fia5l1m6wpsala5ldacnfshiiirhww91iq7hh0djpjlzv1lp9"
         "node_modules/hasown")
   (list "hono" "4.13.24"
         "01q71l16g6ayv120ikmbssa3skfclmnhy24imfvxmq1siz41w5i9"
         "node_modules/hono")
   (list "hosted-git-info" "7.0.2"
         "0ans69bl7kfhl22ajrj8pgsrlxyqbd4fly3f51aypjnd3wvklwv7"
         "node_modules/hosted-git-info")
   (list "http-errors" "2.0.1"
         "0qbc38g805qi9bcywg082sz8kdgxkq4fssgjlfcrc1xg3fqvnqmd"
         "node_modules/http-errors")
   (list "https-proxy-agent" "7.0.6"
         "1q603cjw6z348j2i7k7s5zb3kp91hi9lml298bv84214wpl8j3wn"
         "node_modules/https-proxy-agent")
   (list "iconv-lite" "0.7.3"
         "0h9rismiyic8f7hmy4g7gsjg86bqygi5y1q7kr1s0c726dvrny20"
         "node_modules/iconv-lite")
   (list "index-to-position" "1.2.0"
         "0b0bml9wlcga3gffnkhk0p5hbz6bhswj01v34wksk18hla7420f9"
         "node_modules/index-to-position")
   (list "inflection" "3.0.2"
         "0jbf8fw538aa0xciwcv0iy5fglnvy093wy7xnbh918nzbfsyc35i"
         "node_modules/inflection")
   (list "inherits" "2.0.4"
         "1bxg4igfni2hymabg8bkw86wd3qhhzhsswran47sridk3dnbqkfr"
         "node_modules/inherits")
   (list "inquirer" "12.11.1"
         "10rcz7sxnwlyf7ck74722bn2kcspm7c2ji4sapgyap72sd82bdr2"
         "node_modules/inquirer")
   (list "inquirer-autocomplete-standalone" "0.8.1"
         "0wimbknvqx2sp96ik9hddpwg83hy4pwgdf4pjmf8acnvy5hsavx6"
         "node_modules/inquirer-autocomplete-standalone")
   (list "@inquirer/core" "3.1.2"
         "08bmmkmn9zd14cr987inv0k1mi94wpcq984l6alw70ps5c4krbai"
         "node_modules/inquirer-autocomplete-standalone/node_modules/@inquirer/core")
   (list "figures" "3.2.0"
         "1pzcy96zv5nbl9k2gclqy8nb0msq0amazsmnkjsrr41liqw6skvd"
         "node_modules/inquirer-autocomplete-standalone/node_modules/@inquirer/core/node_modules/figures")
   (list "@inquirer/type" "1.5.5"
         "1j8m3dhdk8spkbl261x202cz44y8s24hd79gd7vkipn2nv2fmp49"
         "node_modules/inquirer-autocomplete-standalone/node_modules/@inquirer/type")
   (list "@types/node" "20.19.43"
         "0gcgcp8d22ajwxy3rxrsa34vwp41k3364qpqkjznvcnjjv5z4qwr"
         "node_modules/inquirer-autocomplete-standalone/node_modules/@types/node")
   (list "ansi-regex" "5.0.1"
         "1ng0r2k4mcz7b2bfr6g1dschnxm0vifaslsvv2smv06smb6ss3hf"
         "node_modules/inquirer-autocomplete-standalone/node_modules/ansi-regex")
   (list "ansi-styles" "4.3.0"
         "0zwqsx67hr7m4a8dpd0jzkp2rjm5v7938x4rhcqh7djsv139llrc"
         "node_modules/inquirer-autocomplete-standalone/node_modules/ansi-styles")
   (list "chalk" "4.1.2"
         "02prgl8d52k2vgxnssx06ha2sjm2vp6v6s6kqgkar1ryllx68k78"
         "node_modules/inquirer-autocomplete-standalone/node_modules/chalk")
   (list "escape-string-regexp" "1.0.5"
         "0iy3jirnnslnfwk8wa5xkg56fnbmg7bsv5v2a1s0qgbnfqp7j375"
         "node_modules/inquirer-autocomplete-standalone/node_modules/escape-string-regexp")
   (list "mute-stream" "1.0.0"
         "1123vf1lv77h21xzx7xa0p0xmk9a9r51ip5zfgzpyi9v9gdi2az5"
         "node_modules/inquirer-autocomplete-standalone/node_modules/mute-stream")
   (list "run-async" "3.0.0"
         "0gzzxyl6lqpmh28gr76kmziych0162f004szbknjbkpqwwi2dj61"
         "node_modules/inquirer-autocomplete-standalone/node_modules/run-async")
   (list "strip-ansi" "6.0.1"
         "1jh81jj6cn1lli1c7m6xi0ynra9zdghb1g63v1nib7zlpz87bnwv"
         "node_modules/inquirer-autocomplete-standalone/node_modules/strip-ansi")
   (list "intl-messageformat" "11.2.15"
         "16nw1c7ygrm19f4xv9hgpzi7db2p1hll9cis7lilz489i7rwh0n9"
         "node_modules/intl-messageformat")
   (list "ip-address" "10.7.7"
         "0siirkywwkxk6bbvi7gzvripic9wnhi9m7z4wh7j1s73mn1v2zfj"
         "node_modules/ip-address")
   (list "ipaddr.js" "1.9.1"
         "1vlg9vgdlx13dvh6h6sg3rgdbp04lkljmn6gxih43zk77xidjhbl"
         "node_modules/ipaddr.js")
   (list "is-docker" "3.0.0"
         "1vnxw8y4p31nx66rbgxhd40jc5zx8akmcf7fpl3gy7n84l5hn8qs"
         "node_modules/is-docker")
   (list "is-fullwidth-code-point" "4.0.0"
         "1mhw57bjw8bkyzz15kf1imrizvz3cza31zin1i65m2nvbmdap3cs"
         "node_modules/is-fullwidth-code-point")
   (list "is-inside-container" "1.0.0"
         "0yz0fbbkypqsx5d5cls1ik8928zkqhwl2kcp4iv7bi2g8fw9bpnv"
         "node_modules/is-inside-container")
   (list "is-interactive" "2.0.0"
         "1w1sjbnv202k30s3jv8cmvdqyqzlymik9qks6g2nxsm45s12afrw"
         "node_modules/is-interactive")
   (list "is-number" "7.0.0"
         "07nmmpplsj1gxzng6fxhnnyfkif9fvhvxa89d5lrgkwqf42w2xbv"
         "node_modules/is-number")
   (list "is-promise" "4.0.0"
         "19s5njn24k6ra9c4skkzjhjfaq0d1izkxxicfsw07ykn70br2f45"
         "node_modules/is-promise")
   (list "is-unicode-supported" "1.3.0"
         "1kw9xfpdnvc4v0nvi7ccpwn1qjgpwfr1fm9ql60bhqh7y2an1lrw"
         "node_modules/is-unicode-supported")
   (list "is-wsl" "3.1.1"
         "1cifp5r1mabbd24d1b81xgnh7dy0js7vwnx3hyj6iry2jsbkzygh"
         "node_modules/is-wsl")
   (list "isexe" "2.0.0"
         "0nc3rcqjgyb9yyqajwlzzhfcqmsb682z7zinnx9qrql8w1rfiks7"
         "node_modules/isexe")
   (list "jackspeak" "3.4.3"
         "0k1f8jj9nd2v0pnxx7hnbrr5k891lj7v73hbcxa3hhy0bwhyibfx"
         "node_modules/jackspeak")
   (list "jose" "6.3.1"
         "1yzg88c3qwkxwn7mgfgxwyd4j9z4sb01snl0sanqcgp7ij3adwh2"
         "node_modules/jose")
   (list "js-tokens" "4.0.0"
         "0lrw3qvcfmxrwwi7p7ng4r17yw32ki7jpnbj2a65ddddv2icg16q"
         "node_modules/js-tokens")
   (list "json-bigint" "1.0.0"
         "1dh3z67vh5084b07y8sklacnidzrddkqjjbc3kz6rcygaclm0ksc"
         "node_modules/json-bigint")
   (list "json-schema-traverse" "1.0.0"
         "08cvg5wysj4r0ax2lvhx7j74l7da8w75klz5pmsc57zj5mi24ch2"
         "node_modules/json-schema-traverse")
   (list "json-schema-typed" "8.0.2"
         "1jbbs2nxga2rfg4hxcipg0zn7j5d3r9rjziz7c3w7x7wwhk43p77"
         "node_modules/json-schema-typed")
   (list "json5" "2.2.3"
         "0yrpsb1frqahc48n6w2jzvhd7m8r9w2w9ylqkg41zl80nqyv7bq8"
         "node_modules/json5")
   (list "jwa" "2.0.1"
         "079lm1m5malvssgz4lxiqvp300gpq6wpmygknvqx5jdxzgwhrg68"
         "node_modules/jwa")
   (list "jws" "4.0.1"
         "04ifx47v412kfslgqgl7shj9im3wivl3f2p3r0311kpq4yq5yfpd"
         "node_modules/jws")
   (list "locate-path" "7.2.0"
         "1038z3i95cp2qd8raq2w3451gkg5vxiwggpwly9r92qiqn3wy4ac"
         "node_modules/locate-path")
   (list "loud-rejection" "2.2.0"
         "1ygqfjv7lpxlig53w7appz1av8nqz6s8g566yg9qkyxqpg4gl1rc"
         "node_modules/loud-rejection")
   (list "signal-exit" "3.0.7"
         "1a10ixkiak24yy6s7p9m7c6v9jkz2fm7wxgc2l3614dbdbx275j3"
         "node_modules/loud-rejection/node_modules/signal-exit")
   (list "lru-cache" "10.4.3"
         "1vcnakqqjix4vgxpn49fkbf821fvj2msm9x79r8arapagd97p88f"
         "node_modules/lru-cache")
   (list "math-intrinsics" "1.1.0"
         "19s3yi9ziz007ymq0r1k2xk1nrg2m5lc9kw8vy3c0ga9fmaw7hmq"
         "node_modules/math-intrinsics")
   (list "media-typer" "1.1.1"
         "0s5k3i6sgcfgh010qhsm3dagjx3h751x257h715spr8f2gjfybs1"
         "node_modules/media-typer")
   (list "merge-descriptors" "2.0.0"
         "1khx20ml70ll3k69qsq8p9ybz967mykrks8ak79m46f7bwm3525f"
         "node_modules/merge-descriptors")
   (list "micromatch" "4.0.8"
         "0imwf6rb3y6z95n14ay4d5gzr34rf8zya6ab09gwjfzz1br0b3f7"
         "node_modules/micromatch")
   (list "picomatch" "2.3.2"
         "1rmcxh6pfgcgygygg1ivpppv9d5pk9an4q8iaan1bj5y2nh3p12c"
         "node_modules/micromatch/node_modules/picomatch")
   (list "mime-db" "1.54.0"
         "0864s7g498w1f95yvgq0ayqlgpb8x49jfb80qmcbvsnhcm70a89b"
         "node_modules/mime-db")
   (list "mime-types" "3.0.2"
         "1b6j7px7npv0gli3v249m5a1rc2m8x3qxxpva23zy0y3af1x579g"
         "node_modules/mime-types")
   (list "mimic-function" "5.0.1"
         "0rdcn0xspj0xb9cy8ydmlkvr5a6air1sjb0rvcq6b0fs1wgh1h3c"
         "node_modules/mimic-function")
   (list "minimatch" "9.0.9"
         "0y04nhx30qi0ab8ipnr93mqy40qm928w33n7jch59khpxyiwja3x"
         "node_modules/minimatch")
   (list "minipass" "7.1.3"
         "04kxs8if6f6vj9vkhhrnzp3y58fls2300mlfr7yy6m9pfjz63b2j"
         "node_modules/minipass")
   (list "ms" "2.1.3"
         "1ii24v83yrryzmj9p369qxmpr53337kkqbdaklpmbv9hwlanwqgn"
         "node_modules/ms")
   (list "mute-stream" "2.0.0"
         "1dfx50379wp0bksan6shl0fq19q68iaqrmcwh7kmdclih009xvb5"
         "node_modules/mute-stream")
   (list "negotiator" "1.1.0"
         "1m6fj8fixhv6hcjnfipsal14h82zh6ipzjgaln4r39lyna1s5b84"
         "node_modules/negotiator")
   (list "content-type" "2.1.0"
         "0n6pa2s08s6fibxay10y4lk5sb2bw32l5a9s4vfrcypqvpjqx827"
         "node_modules/negotiator/node_modules/content-type")
   (list "node-domexception" "1.0.0"
         "0wf9c2mxlzvr2cjwdlg1kgml40idsdyccaswp03pi2ch909k98pb"
         "node_modules/node-domexception")
   (list "node-fetch" "3.3.2"
         "1ardip9x9gicwpbpv1nqw7f8cdngcg0ydy2l9dmjg3rz6q7gjnk1"
         "node_modules/node-fetch")
   (list "normalize-package-data" "6.0.2"
         "08r5k2b7gm9j4j4njws7mvx2dhyymvim5z4lv5rfp3xcxr2jqk4c"
         "node_modules/normalize-package-data")
   (list "normalize-path" "3.0.0"
         "1zl49w6pdbgi96sgxpzr0gizcj261v6mxv8rx70csmf5ap53r60b"
         "node_modules/normalize-path")
   (list "object-assign" "4.1.1"
         "1v999sycxcp74j2pikdhyinm2d80p2bsy4nnrrnb59rv4rm74bbq"
         "node_modules/object-assign")
   (list "object-inspect" "1.14.0"
         "0j7msph6v3lp3414dl17z65n8nz26rdcw0qi8zih7xd85hy7r9nk"
         "node_modules/object-inspect")
   (list "on-finished" "2.4.2"
         "108sbpq5qy0g880wglwl1sr5fls1lib5skxvfp9dzwg9ajhcrxy9"
         "node_modules/on-finished")
   (list "once" "1.4.0"
         "1kygzk36kdcfiqz01dhql2dk75rl256m2vlpigv9iikhlc5lclfg"
         "node_modules/once")
   (list "onetime" "7.0.0"
         "1i6d8nlzpcgf76hah6rzp37ldfmxlr6kpwwsj0fscmi46is6jdg3"
         "node_modules/onetime")
   (list "open" "10.2.0"
         "1savhag7kknqskrsmbqhsrzvxlr5x341rvg0r2jq49l0f490vdmm"
         "node_modules/open")
   (list "ora" "8.2.0"
         "0b6i6v114cysh2qr98ljbdb5ii2s0r3zwfqpggbpzzwg3f27jhzl"
         "node_modules/ora")
   (list "is-unicode-supported" "2.1.0"
         "0qnkzlhkxra98ahzbpcr0w3sd2h22wrffn26gg5zjbz61r0c09jr"
         "node_modules/ora/node_modules/is-unicode-supported")
   (list "log-symbols" "6.0.0"
         "0xd8bhclw72xqs946nc5ql9qh7mfs94890q9l4pdvy3zphldylch"
         "node_modules/ora/node_modules/log-symbols")
   (list "is-unicode-supported" "1.3.0"
         "1kw9xfpdnvc4v0nvi7ccpwn1qjgpwfr1fm9ql60bhqh7y2an1lrw"
         "node_modules/ora/node_modules/log-symbols/node_modules/is-unicode-supported")
   (list "p-limit" "4.0.0"
         "1g9n1xalbyy76nibky9bbxfjmcwczc785ydjp0ssr8gag72c1zl9"
         "node_modules/p-limit")
   (list "p-locate" "6.0.0"
         "126m7n3qr8kc2ylx2pawkhzfi0rfqh9s0bp40lcc3ncysd492xq2"
         "node_modules/p-locate")
   (list "p-map" "7.1.2"
         "0za120x5yibp1g9wpr610ij7rrby8vl5vcf1b3wizmpzxx10b7b1"
         "node_modules/p-map")
   (list "package-json-from-dist" "1.0.1"
         "082fpkvrfsxnsrzdqjf7mzaa8qzavzidavf5n4bhx7b88cz4hp0k"
         "node_modules/package-json-from-dist")
   (list "parse-json" "8.3.0"
         "0j6i8wxks1p16bnps6lvjzi7sgi5q7i2v5zig6rfp9xmpzxnhz21"
         "node_modules/parse-json")
   (list "parseurl" "1.3.3"
         "06h2bx1rilkdir3v9jlg94r1q2fn895s0vxjjs0wx5z027x4pvsn"
         "node_modules/parseurl")
   (list "path-exists" "5.0.0"
         "17sdgbs7nb0j682v81qq5rhf8vxlp1zf9k67w5n5gpgasy6bk4wv"
         "node_modules/path-exists")
   (list "path-key" "3.1.1"
         "14kvp849wnkg6f3dqgmcb73nnb5k6b3gxf65sgf0x0qlp6n9k2ab"
         "node_modules/path-key")
   (list "path-scurry" "1.11.1"
         "029l4iwj6k606dm55hp9d63bxjwswcaskhkgyyb7hc4bs0f3ikpx"
         "node_modules/path-scurry")
   (list "path-to-regexp" "8.4.2"
         "0y5xr95pidzbnbi524y08d3gnapr9p2q0yyczrya58mhaff2lwg8"
         "node_modules/path-to-regexp")
   (list "picocolors" "1.1.1"
         "1nc2z3w16wpz2840srcwyxd747khwfvh66yigyrpwywn0wldpbnk"
         "node_modules/picocolors")
   (list "picomatch" "4.0.7"
         "1a20wz4mq49bigbh7dszhyaxz7d6358gv521izy9zgfdwcxlcyv9"
         "node_modules/picomatch")
   (list "pkce-challenge" "5.0.2"
         "1ilxf1mf5hgm3ngwnc17mv90x0kv1lrrflb4mwknz7hxjkrhpmy3"
         "node_modules/pkce-challenge")
   (list "proxy-addr" "2.0.8"
         "11r55gx7w5cll6n4yw6zg6y60fq0lg9nlhlsi2r5424bnxaq1k7z"
         "node_modules/proxy-addr")
   (list "qs" "6.17.2"
         "096nfism26rhd1gx6kxgpznk6m6ndaqgnmwqsh3dz1sm0izm1z3s"
         "node_modules/qs")
   (list "range-parser" "1.3.0"
         "1bhgiw8k39icavl8qkyzj6q8pbrkwzlmc0k86aqqhryvfb09xdsi"
         "node_modules/range-parser")
   (list "raw-body" "3.0.2"
         "1nqrhjp2v55z7rd13f1qlgnk6vgc4hmd9c8awnxmipina012mpk6"
         "node_modules/raw-body")
   (list "read-package-up" "11.0.0"
         "06a85clh7nm6ihaz332fkv6b1nydpakm9rxaw7b11lkrvfmjjj7v"
         "node_modules/read-package-up")
   (list "read-pkg" "9.0.1"
         "1p9sw58j5ax1kxmv9nkd26kymbrvzcbqqv7wm6pc9rwmcrnmci2p"
         "node_modules/read-pkg")
   (list "readdirp" "4.1.2"
         "0njzcnyjv31k0lw1rswaay334iyck4wvx6wwjdmzxbhlcfxa4vkn"
         "node_modules/readdirp")
   (list "require-from-string" "2.0.2"
         "10ldp2bzb86czf47kmvirn9x2976yh6g0my7l1spg3whcm4llsfb"
         "node_modules/require-from-string")
   (list "restore-cursor" "5.1.0"
         "1za89f448645ygwy8m40v756h3i4fwlm3jvbvd1hda2xcnahkr7s"
         "node_modules/restore-cursor")
   (list "rimraf" "5.0.10"
         "0xm2ybj4vpf16p1rkhvvmx95z7kvcic8xdmic6agxqlrjvv5a1vx"
         "node_modules/rimraf")
   (list "router" "2.3.0"
         "0nrwvq3xlvf866ir3favkpy21ggwj8fyhfdfbl64qwpmzzkkf239"
         "node_modules/router")
   (list "run-applescript" "7.1.0"
         "17ccrallz3df13sh6pdkpfcni3i3gharlzh236qxd85a2xqwx6nj"
         "node_modules/run-applescript")
   (list "run-async" "4.0.6"
         "0lc1an955w44n670nzq3i5j0w03s7xhz4w1xx0hl2jvfj9i2d4v7"
         "node_modules/run-async")
   (list "rxjs" "7.8.2"
         "10mcdzpzb20bqx4g89ikvjihjgb62dgjr89ysmxzsvvjv7zzh4i3"
         "node_modules/rxjs")
   (list "safe-buffer" "5.2.1"
         "1s5kvjpwqsc682zcy71h9c6pxla21sysfwj270x6jjkca421h62x"
         "node_modules/safe-buffer")
   (list "safer-buffer" "2.1.2"
         "1cx383s7vchfac8jlg3mnb820hkgcvhcpfn9w4f0g61vmrjjz0bq"
         "node_modules/safer-buffer")
   (list "semver" "7.8.6"
         "1gvirlhhqd90i2jlj11zq5kibmjxnbi6xhf60c25s7lb9qr4qn66"
         "node_modules/semver")
   (list "send" "1.2.1"
         "0wn46l21fl21yf5abnx3yr6fr2kq4cxm7ggf5g5xs8yx2srly9gs"
         "node_modules/send")
   (list "serve-static" "2.2.1"
         "0hszcbfcncifwgxk060jy1andx4b7pzjbvig40cfnwlknlmzgm1n"
         "node_modules/serve-static")
   (list "server-destroy" "1.0.1"
         "0hdh0mlfrfvdimmw4j6z6k354acsfq9w0lmhvgj698mjbwhypa65"
         "node_modules/server-destroy")
   (list "setprototypeof" "1.2.0"
         "1qnzx8bl8h1vga28pf59mjd52wvh1hf3ma18d4zpwmijlrpcqfy8"
         "node_modules/setprototypeof")
   (list "shebang-command" "2.0.0"
         "0vjmdpwcz23glkhlmxny8hc3x01zyr6hwf4qb3grq7m532ysbjws"
         "node_modules/shebang-command")
   (list "shebang-regex" "3.0.0"
         "13wmb23w5srjpn9xx1c85yk5jbc5z9ypg0iz33h6nv5jdnmapnzy"
         "node_modules/shebang-regex")
   (list "side-channel" "1.1.1"
         "1mbv5s4a2yn8jmxl5mc6769360sjxm0gjf6r7hm6209r427vrvg6"
         "node_modules/side-channel")
   (list "side-channel-list" "1.0.1"
         "1xvlmx2r27q14gg1qzns3fy8r2sp0r281y25f1sp5rsv46n98g3r"
         "node_modules/side-channel-list")
   (list "side-channel-map" "1.0.1"
         "1mhnf4m2zdv1ikvjk74v6d7fhr2bzn41a6w95nbcq2rh45j6n99v"
         "node_modules/side-channel-map")
   (list "side-channel-weakmap" "1.0.2"
         "0vnhs2whvv59nkqdsfpmd1fwrcjzh2ka5z8giy68kbg7qpq58aiv"
         "node_modules/side-channel-weakmap")
   (list "signal-exit" "4.1.0"
         "15dpm2y84hd7ybqy89raj6xza56dfj92i1vkad0sdxpc26l5hfwx"
         "node_modules/signal-exit")
   (list "slice-ansi" "5.0.0"
         "05lz2bbirhfdz6141z6wcnc3319hll4y0qjwi5a7i2850v6qfgg9"
         "node_modules/slice-ansi")
   (list "spdx-correct" "3.2.0"
         "0y32wkj4ycki9f32ak8k63ghjngcrvj3ndamdzksxg6rcyjwf1pi"
         "node_modules/spdx-correct")
   (list "spdx-exceptions" "2.5.0"
         "0mijsdb3jiifcb2yf6srrc5nckwmc5s0wmpjb85bds0m4k95saf5"
         "node_modules/spdx-exceptions")
   (list "spdx-expression-parse" "3.0.1"
         "07wx8hayl59gdvp0qgvpb2vbncvxzmqg70gdfi738bj1c1m9xa01"
         "node_modules/spdx-expression-parse")
   (list "spdx-license-ids" "3.0.24"
         "175xj55vqvhvs76fm879xcswc814kc59mb4bimc5qvwapkmivjrc"
         "node_modules/spdx-license-ids")
   (list "split-lines" "3.0.0"
         "00ja6slvzb3my4l8yj11ni3z2db27f1lkhn1d7hsfwv8biw182x2"
         "node_modules/split-lines")
   (list "statuses" "2.0.2"
         "1q4zjhjprvhdjc32px6b4b0i3ffn1mbqygp7yilbb204f4j0m06a"
         "node_modules/statuses")
   (list "stdin-discarder" "0.2.2"
         "0213rnvrhjnzmqnzyzmfk0smfray9lmzrihh7xrq6dbsv95frhj4"
         "node_modules/stdin-discarder")
   (list "string-width" "7.2.0"
         "1wzipf9yyzrklrv5g1f7h46p6j8z31nkx5g2dycgdpnak0d9141y"
         "node_modules/string-width")
   (list "string-width" "4.2.3"
         "0d19spdisrqxd6311fc7z1yg34ww6rwh1zxdk6pnk03fnaqlzfxd"
         "node_modules/string-width-cjs")
   (list "ansi-regex" "5.0.1"
         "1ng0r2k4mcz7b2bfr6g1dschnxm0vifaslsvv2smv06smb6ss3hf"
         "node_modules/string-width-cjs/node_modules/ansi-regex")
   (list "emoji-regex" "8.0.0"
         "01xi3ikahnlj77h2gqs3jb7kmnxn1nsb9dmnpvpqw288zgxxkk5m"
         "node_modules/string-width-cjs/node_modules/emoji-regex")
   (list "is-fullwidth-code-point" "3.0.0"
         "0jmw03rxmbwbrkx0a8wq05qsjhdrx9jn3vns88dhy1y6bnp5shbg"
         "node_modules/string-width-cjs/node_modules/is-fullwidth-code-point")
   (list "strip-ansi" "6.0.1"
         "1jh81jj6cn1lli1c7m6xi0ynra9zdghb1g63v1nib7zlpz87bnwv"
         "node_modules/string-width-cjs/node_modules/strip-ansi")
   (list "strip-ansi" "7.2.0"
         "0gsl102g2x95xl1vyp2s3z9wb8ak9blc9frsfwrfy8jhdbl1v81g"
         "node_modules/strip-ansi")
   (list "strip-ansi" "6.0.1"
         "1jh81jj6cn1lli1c7m6xi0ynra9zdghb1g63v1nib7zlpz87bnwv"
         "node_modules/strip-ansi-cjs")
   (list "ansi-regex" "5.0.1"
         "1ng0r2k4mcz7b2bfr6g1dschnxm0vifaslsvv2smv06smb6ss3hf"
         "node_modules/strip-ansi-cjs/node_modules/ansi-regex")
   (list "strip-bom" "5.0.0"
         "0bgdqgb02p61a1gdbgiwj93330q7wmafac2m117h6pzr1l5vwr15"
         "node_modules/strip-bom")
   (list "supports-color" "7.2.0"
         "0jjyglzdzscmhgidn43zc218q5jf9h03hmaaq9h4wqil2vywlspi"
         "node_modules/supports-color")
   (list "to-regex-range" "5.0.1"
         "1ms2bgz2paqfpjv1xpwx67i3dns5j9gn99il6cx5r4qaq9g2afm6"
         "node_modules/to-regex-range")
   (list "toidentifier" "1.0.1"
         "021fp42m51qbqbqabwhxky8bkfkkwza65lqiz7d2gqwd91vwqvqq"
         "node_modules/toidentifier")
   (list "tslib" "2.9.1"
         "02k782x297dqwiilc0vmgdcf5gwlmsvc2g24hsq63hqjnm3ax4l0"
         "node_modules/tslib")
   (list "type-fest" "4.41.0"
         "0cl98zyggxrvx5w8adbyr4wvg3l4fmzcqrgia8q1kjfxlvh6kqbx"
         "node_modules/type-fest")
   (list "type-is" "2.1.0"
         "1z02ncgm0xqw2q9g4k20jbac129hk1dfxz5l5h68wj6dd66hhlws"
         "node_modules/type-is")
   (list "content-type" "2.1.0"
         "0n6pa2s08s6fibxay10y4lk5sb2bw32l5a9s4vfrcypqvpjqx827"
         "node_modules/type-is/node_modules/content-type")
   (list "undici-types" "6.21.0"
         "0vfidx8iwc7ab1p13fxy6bf35njqkii6nkwgah78b249w6jsk8fg"
         "node_modules/undici-types")
   (list "unicorn-magic" "0.1.0"
         "1d0z9xphm1z87qbba3jfinlifp4cad70myc4vaqfl08j1w8m2bp0"
         "node_modules/unicorn-magic")
   (list "unpipe" "1.0.0"
         "1dnzbqfmchls4jyvkw0wnkc09pig98y66zzsy3lizgyls435xyrd"
         "node_modules/unpipe")
   (list "url-template" "2.0.8"
         "1lmly8qb03hz9nwpi9sqm5bgjm5vncybpg3kzp1j6126cvdq6ira"
         "node_modules/url-template")
   (list "validate-npm-package-license" "3.0.4"
         "137xfxkycbb0cp1gxxmc1mff6jrihkzzhx9avza338a19nryyrh1"
         "node_modules/validate-npm-package-license")
   (list "vary" "1.1.2"
         "0wbf4kmfyzc23dc0vjcmymkd1ks50z5gvv23lkkkayipf438cy3k"
         "node_modules/vary")
   (list "web-streams-polyfill" "3.3.3"
         "0m5v1r411b7vlziw4bgk1vxc8mkxbnklsq20bk9ylqq2vk9kiq8y"
         "node_modules/web-streams-polyfill")
   (list "which" "2.0.2"
         "1p2fkm4lr36s85gdjxmyr6wh86dizf0iwmffxmarcxpbvmgxyfm1"
         "node_modules/which")
   (list "wrap-ansi" "6.2.0"
         "1y3qsslrq9zlxgpmr0p1g5wnq39csj39dg2pll03g1sdy09c8vyl"
         "node_modules/wrap-ansi")
   (list "wrap-ansi" "7.0.0"
         "0bx4bkwfli34343rl97qy5pdg3zmskinsf8mlkv3isfj1d8v7587"
         "node_modules/wrap-ansi-cjs")
   (list "ansi-regex" "5.0.1"
         "1ng0r2k4mcz7b2bfr6g1dschnxm0vifaslsvv2smv06smb6ss3hf"
         "node_modules/wrap-ansi-cjs/node_modules/ansi-regex")
   (list "ansi-styles" "4.3.0"
         "0zwqsx67hr7m4a8dpd0jzkp2rjm5v7938x4rhcqh7djsv139llrc"
         "node_modules/wrap-ansi-cjs/node_modules/ansi-styles")
   (list "emoji-regex" "8.0.0"
         "01xi3ikahnlj77h2gqs3jb7kmnxn1nsb9dmnpvpqw288zgxxkk5m"
         "node_modules/wrap-ansi-cjs/node_modules/emoji-regex")
   (list "is-fullwidth-code-point" "3.0.0"
         "0jmw03rxmbwbrkx0a8wq05qsjhdrx9jn3vns88dhy1y6bnp5shbg"
         "node_modules/wrap-ansi-cjs/node_modules/is-fullwidth-code-point")
   (list "string-width" "4.2.3"
         "0d19spdisrqxd6311fc7z1yg34ww6rwh1zxdk6pnk03fnaqlzfxd"
         "node_modules/wrap-ansi-cjs/node_modules/string-width")
   (list "strip-ansi" "6.0.1"
         "1jh81jj6cn1lli1c7m6xi0ynra9zdghb1g63v1nib7zlpz87bnwv"
         "node_modules/wrap-ansi-cjs/node_modules/strip-ansi")
   (list "ansi-regex" "5.0.1"
         "1ng0r2k4mcz7b2bfr6g1dschnxm0vifaslsvv2smv06smb6ss3hf"
         "node_modules/wrap-ansi/node_modules/ansi-regex")
   (list "ansi-styles" "4.3.0"
         "0zwqsx67hr7m4a8dpd0jzkp2rjm5v7938x4rhcqh7djsv139llrc"
         "node_modules/wrap-ansi/node_modules/ansi-styles")
   (list "emoji-regex" "8.0.0"
         "01xi3ikahnlj77h2gqs3jb7kmnxn1nsb9dmnpvpqw288zgxxkk5m"
         "node_modules/wrap-ansi/node_modules/emoji-regex")
   (list "is-fullwidth-code-point" "3.0.0"
         "0jmw03rxmbwbrkx0a8wq05qsjhdrx9jn3vns88dhy1y6bnp5shbg"
         "node_modules/wrap-ansi/node_modules/is-fullwidth-code-point")
   (list "string-width" "4.2.3"
         "0d19spdisrqxd6311fc7z1yg34ww6rwh1zxdk6pnk03fnaqlzfxd"
         "node_modules/wrap-ansi/node_modules/string-width")
   (list "strip-ansi" "6.0.1"
         "1jh81jj6cn1lli1c7m6xi0ynra9zdghb1g63v1nib7zlpz87bnwv"
         "node_modules/wrap-ansi/node_modules/strip-ansi")
   (list "wrappy" "1.0.2"
         "1yzx63jf27yz0bk0m78vy4y1cqzm113d2mi9h91y3cdpj46p7wxg"
         "node_modules/wrappy")
   (list "wsl-utils" "0.1.0"
         "1m4dv580c981pkwlb01vsg4j7gzwswc2n8vriljaa0nmp6gbdjyj"
         "node_modules/wsl-utils")
   (list "yocto-queue" "1.2.2"
         "1bhbd2ncrbx8ijmpfpwil87lzykr3fiwf4pvrsr1dg6g7wav3rv9"
         "node_modules/yocto-queue")
   (list "yoctocolors-cjs" "2.1.3"
         "0km080fn8snyfsw6bd1scclv3iqr1d87xz1n32bzgpwc2sdz24rp"
         "node_modules/yoctocolors-cjs")
   (list "zod" "3.25.76"
         "0xw3m1qdqbqam3fhxiv8ag9l9kampywwx4gfcjmis36xy02il7wy"
         "node_modules/zod")
   (list "zod-to-json-schema" "3.25.2"
         "1x4kiprzcpvwmzyw9i1h1m4lqjyxy23z3j8rq7b4zzralfsrm4d4"
         "node_modules/zod-to-json-schema")
))

(define %clasp-node-bin-links
  ;; (link target), both relative to the package directory, as npm
  ;; creates them in each node_modules/.bin.
  (list
   (list "node_modules/.bin/glob" "../glob/dist/esm/bin.mjs")
   (list "node_modules/.bin/is-docker" "../is-docker/cli.js")
   (list "node_modules/.bin/is-inside-container" "../is-inside-container/cli.js")
   (list "node_modules/.bin/json5" "../json5/lib/cli.js")
   (list "node_modules/.bin/node-which" "../which/bin/node-which")
   (list "node_modules/.bin/rimraf" "../rimraf/dist/esm/bin.mjs")
   (list "node_modules/.bin/semver" "../semver/bin/semver.js")
))

;; What the node-google-clasp package hands to its build: one download
;; derivation per tarball, named after the path it belongs at, and the
;; name/path pairs that tell the build where to unpack each one.
(define %clasp-node-inputs
  (map (lambda (spec)
         (match spec
           ((name version digest path)
            (cons (clasp-input-name path)
                  (clasp-npm-origin name version digest)))))
       %clasp-node-modules))

(define %clasp-node-install-plan
  (map (lambda (spec)
         (match spec
           ((_ _ _ path) (cons (clasp-input-name path) path))))
       %clasp-node-modules))
