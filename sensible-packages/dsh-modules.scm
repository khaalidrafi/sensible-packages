;;; dsh's npm dependency tree, generated at packaging time; do not edit.
;;;
;;; One row per tarball npm installs for @deepseek-ai/dsh on linux-x64:
;;;   (npm-name version sha256 install-path)
;;; INSTALL-PATH is relative to the package directory and is also where npm
;;; would unpack it, nested node_modules included.  To refresh this file after
;;; bumping dsh: extract the new tarball, run
;;;   npm install --package-lock-only --ignore-scripts --no-audit --no-fund
;;; in it, keep the packages whose os/cpu/libc fields still match linux-x64,
;;; hash every remaining registry tarball with `guix hash -f nix-base32', and
;;; emit one row per package at the install path the lockfile names.

(define-module (sensible-packages dsh-modules)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix base32)
  #:use-module (ice-9 match)
  #:export (%dsh-node-modules %dsh-node-bin-links %dsh-node-inputs
            %dsh-node-install-plan dsh-npm-origin dsh-input-name))

(define (dsh-npm-origin name version digest)
  "Return the origin of npm package NAME at VERSION as a tarball, where
DIGEST is the base-32 sha256 of the tarball.

These origins are used as build inputs, so each one only downloads and
verifies; the dsh build unpacks them into its node_modules tree."
  ;; Scoped packages live under /@scope/ but their file name drops the scope:
  ;; @img/sharp-linux-x64 is served as /@img/sharp-linux-x64/-/sharp-....tgz.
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

(define (dsh-input-name install-path)
  "Return the build-input name under which the tarball that belongs at
INSTALL-PATH is handed to the build.  Install paths are unique, so sanitising
one identifies the dependency it holds: \"node_modules/@img/sharp-linux-x64\"
becomes \"node-modules-img-sharp-linux-x64\"."
  (list->string
   (map (lambda (c) (if (or (char=? c #\/) (char=? c #\@) (char=? c #\_))
                        #\-
                        c))
        (string->list install-path))))

(define %dsh-node-modules
  (list
   (list "@agentclientprotocol/sdk" "1.4.0"
         "0dss6rj7zxr6w1dpahjc1dl4068ld8glv66cbdp402avf3vv1gjp"
         "node_modules/@agentclientprotocol/sdk")
   (list "@anthropic-ai/sdk" "0.129.0"
         "1cnzwbhsdn50wvg1z27z9lrzl3jripxxgbnvmn7yjbqx8wqs3yys"
         "node_modules/@anthropic-ai/sdk")
   (list "@aws-sdk/client-bedrock-runtime" "3.1127.0"
         "1vdn38cnb7f6ys18l63yk7imhal9q2xs6k25kw5iva77w8b3d66b"
         "node_modules/@aws-sdk/client-bedrock-runtime")
   (list "@aws-sdk/core" "3.981.4"
         "1d7khmhnh4yarapaifq9imda8rjzkbcyziv71fdad3lkwqqb147b"
         "node_modules/@aws-sdk/core")
   (list "@aws-sdk/credential-provider-env" "3.972.88"
         "0ck0igqx14gvh3l0zqn3jy3s2lp28zshf89fja112k1q2ig72agk"
         "node_modules/@aws-sdk/credential-provider-env")
   (list "@aws-sdk/credential-provider-http" "3.972.91"
         "0c7kv2r3fz5hl1ag27xcl30mxxs9nhx0ba0fv636rl1fd1zmkf2l"
         "node_modules/@aws-sdk/credential-provider-http")
   (list "@smithy/node-http-handler" "4.14.2"
         "0j0pj28p018pj5f4z9yrbylmdlbw4swnrwszd55ipl19yxw1ryc9"
         "node_modules/@aws-sdk/credential-provider-http/node_modules/@smithy/node-http-handler")
   (list "@aws-sdk/credential-provider-ini" "3.973.35"
         "05h2wg7mfk1xhpiw819s0zqd560hnm3604gsqbgqgizj1xybahfm"
         "node_modules/@aws-sdk/credential-provider-ini")
   (list "@aws-sdk/credential-provider-login" "3.972.96"
         "128v5008ss4krzb8fiz6r0ppcmv9x0l63vqv38xlsq037jafvi9d"
         "node_modules/@aws-sdk/credential-provider-login")
   (list "@aws-sdk/credential-provider-node" "3.972.82"
         "0310dcd92rkixcq6z7mbva9d4dw0ii9yqvxjzlvxq7inkqhk51rg"
         "node_modules/@aws-sdk/credential-provider-node")
   (list "@aws-sdk/credential-provider-process" "3.972.88"
         "0xklkvnhq4hr0zyniy2cyc08akpzs0sgvi12gb7gqcy2qk0vd6zz"
         "node_modules/@aws-sdk/credential-provider-process")
   (list "@aws-sdk/credential-provider-sso" "3.973.32"
         "1xbv726fs39dw10ylkdclgpk4j4jbd7nrw94pdgh52w52rx3q0i2"
         "node_modules/@aws-sdk/credential-provider-sso")
   (list "@aws-sdk/token-providers" "3.1188.0"
         "08d5v5bb6wbm0yfkigrz8qq33kqmgc7lpkmxx22lx3j3fmxjini9"
         "node_modules/@aws-sdk/credential-provider-sso/node_modules/@aws-sdk/token-providers")
   (list "@aws-sdk/credential-provider-web-identity" "3.972.94"
         "1wjam24k0arvasnlp3zn9wjdpylsavsh27j1qzrvdv8lysgqvrhq"
         "node_modules/@aws-sdk/credential-provider-web-identity")
   (list "@aws-sdk/eventstream-handler-node" "3.972.44"
         "00akn13dkdh958x5yz9rjg4gmbrhspa30kfq22iwb8x1jyx9scpc"
         "node_modules/@aws-sdk/eventstream-handler-node")
   (list "@aws-sdk/middleware-eventstream" "3.972.40"
         "1zb94nqci2wivzqw4hhgbdnakq5ws222apcq4qpgwv09r1ybbhbq"
         "node_modules/@aws-sdk/middleware-eventstream")
   (list "@aws-sdk/middleware-websocket" "3.972.70"
         "11lxgrk3xx909gi915w4hznb6q7iaj3xb8cz2ph8j2w42yx9xvj2"
         "node_modules/@aws-sdk/middleware-websocket")
   (list "@aws-sdk/nested-clients" "3.998.7"
         "0czfsprjcynfnb4c9zkkzl2jnih0lg0cylwnzdz860dq3a8bd80d"
         "node_modules/@aws-sdk/nested-clients")
   (list "@smithy/node-http-handler" "4.14.2"
         "0j0pj28p018pj5f4z9yrbylmdlbw4swnrwszd55ipl19yxw1ryc9"
         "node_modules/@aws-sdk/nested-clients/node_modules/@smithy/node-http-handler")
   (list "@aws-sdk/signature-v4-multi-region" "3.996.53"
         "00i8qin6nxhb8k5v1fxpx5k1085310m9xl8sdk1qj7jy7m6vi42h"
         "node_modules/@aws-sdk/signature-v4-multi-region")
   (list "@aws-sdk/token-providers" "3.1127.0"
         "1h4m7k7ifmabsqfbnf34sj7p3lap01m62spvrf3xzgivf65ablym"
         "node_modules/@aws-sdk/token-providers")
   (list "@aws-sdk/types" "3.975.2"
         "1637pw3dqgb4q3hdpr0hg0y407id1dfvkgk6mgkckk099cmbiqg9"
         "node_modules/@aws-sdk/types")
   (list "@aws-sdk/xml-builder" "3.972.45"
         "0inqjl4xgv50zi6p724byba33zl4a8lahdssyzb30n357klc1ifm"
         "node_modules/@aws-sdk/xml-builder")
   (list "@aws/lambda-invoke-store" "0.3.0"
         "0rxniijkjvx2qpbgd2d2s70j3i70dfqvbgb8jskkqikfy7bq9lcs"
         "node_modules/@aws/lambda-invoke-store")
   (list "@babel/code-frame" "7.29.17"
         "1kd5vx5nc3zpwrlfp2jag4ld57nq5dwj4fpl3mrjy1wvqi6zgy1g"
         "node_modules/@babel/code-frame")
   (list "@babel/helper-validator-identifier" "7.29.17"
         "1511hh6g9jzqgwb3qy8f27b1806ja3pipldzsbn9mz3b8cfadyvk"
         "node_modules/@babel/helper-validator-identifier")
   (list "@babel/runtime" "7.29.17"
         "1r1xn870z4vqp3qghqhij6qkkyvrsw19bj6p7rkvvg7bl32bbll3"
         "node_modules/@babel/runtime")
   (list "@deepseek-ai/cordis" "4.1.0"
         "1jiffnkvqw8ilqdf2z8gd72rbq8sdz7jl14rw71m42wvmak9j01v"
         "node_modules/@deepseek-ai/cordis")
   (list "@deepseek-ai/cordis-plugin-group" "1.1.0"
         "1l2gx8r3jy0vpb3rh01f1y3ngwjxacl4917d50dy7rq97cyxjqdc"
         "node_modules/@deepseek-ai/cordis-plugin-group")
   (list "@deepseek-ai/cordis-plugin-include" "1.1.0"
         "0jj61cz66h5wd395bqyxaxldb3v1ylg2avnjdgfd19r5v9s6zszy"
         "node_modules/@deepseek-ai/cordis-plugin-include")
   (list "@deepseek-ai/cordis-plugin-loader" "1.1.0"
         "17wkk74b8fsh7zhc5s7v1lkzqgzgj37wpkc8kawql7inhpy6gd5g"
         "node_modules/@deepseek-ai/cordis-plugin-loader")
   (list "@deepseek-ai/cordis-plugin-timer" "1.2.0"
         "0wm2jmxlbn57kxm36qazfybp0kps4226j1yisspqcmid61bmq3nz"
         "node_modules/@deepseek-ai/cordis-plugin-timer")
   (list "@deepseek-ai/cosmokit" "1.9.0"
         "07gpgzhij1qq4spjgn3sjrvjb5scny0w6jqhrg3zcvvzphyh89b2"
         "node_modules/@deepseek-ai/cosmokit")
   (list "@deepseek-ai/dsh-acp" "0.2.2-rc.5"
         "0f6ysg9kmk1iqmfyp349dkyijqh0n3vg2x9jkw8rszyxq97jm437"
         "node_modules/@deepseek-ai/dsh-acp")
   (list "@deepseek-ai/dsh-acp-app" "0.2.2-rc.5"
         "0n1q9g4mgirp8klayi1wg4fwki7m27qrshfdpkjayqi9g5vga2cx"
         "node_modules/@deepseek-ai/dsh-acp-app")
   (list "@deepseek-ai/dsh-action-cards" "0.2.2-rc.5"
         "15dxhz0i5r2b7asfkngxv7a6lh5m808vsaizc21zjinpry8q5cvi"
         "node_modules/@deepseek-ai/dsh-action-cards")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-action-cards/node_modules/zod")
   (list "@deepseek-ai/dsh-agent" "0.2.2-rc.5"
         "021dsvw10bmigkb82sqi0ph9lrqwawd5g30y38zr4vgadx127vs0"
         "node_modules/@deepseek-ai/dsh-agent")
   (list "@deepseek-ai/dsh-agent-default-model" "0.2.2-rc.5"
         "031cbbq0m8hfkv2f0zldzwj0yfdpxfzkaagzvn4ibxlz52izz5sl"
         "node_modules/@deepseek-ai/dsh-agent-default-model")
   (list "@deepseek-ai/dsh-agent-instructions" "0.2.2-rc.5"
         "1i8ns5w729b381xg13lldrnlif0yvgiyxmk4v23hamr20rn37c5d"
         "node_modules/@deepseek-ai/dsh-agent-instructions")
   (list "@deepseek-ai/dsh-agent-loop" "0.2.2-rc.5"
         "0yj5fj0phcnxwj6vxi3blapjj0zhy1mw94pq1q3zn35j8ziz5n7y"
         "node_modules/@deepseek-ai/dsh-agent-loop")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-agent-loop/node_modules/zod")
   (list "@deepseek-ai/dsh-agent-preset" "0.2.2-rc.5"
         "03z7hd1clvg7jwwa3nchkdl6k5rpnqd90rw0vwxgs6wy6a3gimwv"
         "node_modules/@deepseek-ai/dsh-agent-preset")
   (list "@deepseek-ai/dsh-agent-preset-registry" "0.2.2-rc.5"
         "1db869wwfd75a52ihvv0gllgw6747dpla1hmpvdffdchm7sa066x"
         "node_modules/@deepseek-ai/dsh-agent-preset-registry")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-agent-preset-registry/node_modules/zod")
   (list "@deepseek-ai/dsh-agent-team" "0.2.2-rc.5"
         "1sqwn077mjr9jkzjg1plikp3ni7mmhng9kc8bv0c8j3c8k14n65p"
         "node_modules/@deepseek-ai/dsh-agent-team")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-agent-team/node_modules/zod")
   (list "@deepseek-ai/dsh-agent-tool-presentation" "0.2.2-rc.5"
         "15svgxvc2i77wgapr9a95mrwd18r4mji82dqrv2l5873gy9pma2m"
         "node_modules/@deepseek-ai/dsh-agent-tool-presentation")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-agent/node_modules/zod")
   (list "@deepseek-ai/dsh-anonymous-user-id" "0.2.2-rc.5"
         "0dlgkqnfqcqa5c2cix96rylxw9z58nc8d6p7zgx36vm5g2pfn889"
         "node_modules/@deepseek-ai/dsh-anonymous-user-id")
   (list "@deepseek-ai/dsh-api-gateway" "0.2.2-rc.5"
         "1zy4r08s1bdppscylbrn9l5s859iwxj42xjhp1yv1ryak2dfapq6"
         "node_modules/@deepseek-ai/dsh-api-gateway")
   (list "@deepseek-ai/dsh-api-job-controller" "0.2.2-rc.5"
         "004blc49akb3ra0jf47why06hr6frw1l074xp2f72x6flkw0ahq1"
         "node_modules/@deepseek-ai/dsh-api-job-controller")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-api-job-controller/node_modules/zod")
   (list "@deepseek-ai/dsh-api-remote-access" "0.2.2-rc.5"
         "0m4nkg52k1imxmzh7jcivlrqa45cgbgnjr3ifw2qslvdy61hq064"
         "node_modules/@deepseek-ai/dsh-api-remote-access")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-api-remote-access/node_modules/zod")
   (list "@deepseek-ai/dsh-api-remotes" "0.2.2-rc.5"
         "1sb885cpx3r537bln2ihaffimx8d1g593vjg757ajzgg62wy0abh"
         "node_modules/@deepseek-ai/dsh-api-remotes")
   (list "@deepseek-ai/dsh-api-session-controller" "0.2.2-rc.5"
         "1ax8hr4ljq78mq2p0i9c5n1qkxav7x88n21qs8hk23m2d9kg04f7"
         "node_modules/@deepseek-ai/dsh-api-session-controller")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-api-session-controller/node_modules/zod")
   (list "@deepseek-ai/dsh-api-settings-controller" "0.2.2-rc.5"
         "0317qa97rgfgchin188xffyvyrv85dqhml910vr9f68cvf38vs49"
         "node_modules/@deepseek-ai/dsh-api-settings-controller")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-api-settings-controller/node_modules/zod")
   (list "@deepseek-ai/dsh-api-terminal-controller" "0.2.2-rc.5"
         "0pwj68jwx1gdvj8ymamscy9zmqznxrp4cwdf30414ppa6790sz2a"
         "node_modules/@deepseek-ai/dsh-api-terminal-controller")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-api-terminal-controller/node_modules/zod")
   (list "@deepseek-ai/dsh-api-workspace-controller" "0.2.2-rc.5"
         "1cqjn99i3hws8v9zlzd1lw4qj57zlbdk6wzlj2vibq8si5n9i9iy"
         "node_modules/@deepseek-ai/dsh-api-workspace-controller")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-api-workspace-controller/node_modules/zod")
   (list "@deepseek-ai/dsh-api-workspace-files" "0.2.2-rc.5"
         "1ywc39wq0aqiwrn9bmp3mlqxgcyryychwr6lxa5dndipgm0gs9i2"
         "node_modules/@deepseek-ai/dsh-api-workspace-files")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-api-workspace-files/node_modules/zod")
   (list "@deepseek-ai/dsh-app-boot" "0.2.2-rc.5"
         "14z689xjk618w4j0yg3r2qcphnvrvnhpjw3v251m2rpf2c0xasf8"
         "node_modules/@deepseek-ai/dsh-app-boot")
   (list "@deepseek-ai/dsh-atomic-write" "0.2.2-rc.5"
         "0400la4x4fmpqg2cl9lws5yc6yvp28mhj29184hja9zvpwywx9yr"
         "node_modules/@deepseek-ai/dsh-atomic-write")
   (list "@deepseek-ai/dsh-attachment" "0.2.2-rc.5"
         "1yrjnpm1bxikvk2wdj9np2qxkcj7dn422av0864qrwjl87m980qr"
         "node_modules/@deepseek-ai/dsh-attachment")
   (list "@deepseek-ai/dsh-attachment-local" "0.2.2-rc.5"
         "02naa693b1lw7g6wkylmfnbzgb8hsyy4xqsxljrhk35xrf2g0az4"
         "node_modules/@deepseek-ai/dsh-attachment-local")
   (list "@deepseek-ai/dsh-authorization" "0.2.2-rc.5"
         "17d05ahv2gk0islbql0pw2yjjjsk97yci3yqi1hs37xi5zqhax6p"
         "node_modules/@deepseek-ai/dsh-authorization")
   (list "@deepseek-ai/dsh-base" "0.2.2-rc.5"
         "19zvk7v0k75m1lqnzxwwmqy9ril8k3c8rhfc0m8vj0gnr84rjbsn"
         "node_modules/@deepseek-ai/dsh-base")
   (list "@deepseek-ai/dsh-bash-local" "0.2.2-rc.5"
         "0vgfgqbxla9qh8nwz4qs2g2r7z3s0xzndbi00h6ndr57yr1qnaaf"
         "node_modules/@deepseek-ai/dsh-bash-local")
   (list "@deepseek-ai/dsh-bash-sandbox" "0.2.2-rc.5"
         "1f3lyv31dv5aj9ky2gzy3wycc84yma7vwrqnmm7sadl043y1639q"
         "node_modules/@deepseek-ai/dsh-bash-sandbox")
   (list "@deepseek-ai/dsh-brand" "0.2.2-rc.5"
         "0rva95anjwwqfascx2gwq5x5f1r5mvgdkk0669h13dbhzdyqy5c0"
         "node_modules/@deepseek-ai/dsh-brand")
   (list "@deepseek-ai/dsh-chunked-list" "0.2.2-rc.5"
         "0w7xbgi50cg1krr92y8vfhwv8y1xn3m35b1pb96qs5xjrknfx9rn"
         "node_modules/@deepseek-ai/dsh-chunked-list")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-chunked-list/node_modules/zod")
   (list "@deepseek-ai/dsh-client-connection" "0.2.2-rc.5"
         "1smgi7bd8ny03fgqdj01vazqb3zbpsczabga14xbf69qz84x2gzc"
         "node_modules/@deepseek-ai/dsh-client-connection")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-connection/node_modules/zod")
   (list "@deepseek-ai/dsh-client-file-upload" "0.2.2-rc.5"
         "014xbmh1cprqvajiwr3dqarb7nzb1wfpw925g3xslbbh06dj178y"
         "node_modules/@deepseek-ai/dsh-client-file-upload")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-file-upload/node_modules/zod")
   (list "@deepseek-ai/dsh-client-hmr" "0.2.2-rc.5"
         "1b3r6ba67vrxh7jfdqdj1lgjj9bwjk3d9jykb2b34asyimv2v88v"
         "node_modules/@deepseek-ai/dsh-client-hmr")
   (list "@deepseek-ai/dsh-client-locale" "0.2.2-rc.5"
         "1wkciqqxs19v7x7hw0hd52xaidbprvq7jbk1x00rrls16zf121fj"
         "node_modules/@deepseek-ai/dsh-client-locale")
   (list "@deepseek-ai/dsh-client-modules" "0.2.2-rc.5"
         "1qdqqdp29biby9q8c9q6dnxff2d2lnqaiy9wzfqvgcpikrg875yj"
         "node_modules/@deepseek-ai/dsh-client-modules")
   (list "@deepseek-ai/dsh-client-product-analytics" "0.2.2-rc.5"
         "1gqnyxyqnl0hrh7wpc5s5c4hqxf4v29kv8sy1gn4iyjpsx61z986"
         "node_modules/@deepseek-ai/dsh-client-product-analytics")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-product-analytics/node_modules/zod")
   (list "@deepseek-ai/dsh-client-resources" "0.2.2-rc.5"
         "15gpf2fx2f3jrwr28zv3didnpi5k87s1v6k4v562mb25qxjsivrl"
         "node_modules/@deepseek-ai/dsh-client-resources")
   (list "@deepseek-ai/dsh-client-shortcuts" "0.2.2-rc.5"
         "0v6swzzj190dn20b6cpkvx91fxqf63r1k5da25jalxah90znc6zz"
         "node_modules/@deepseek-ai/dsh-client-shortcuts")
   (list "@deepseek-ai/dsh-client-ui-account-notifications" "0.2.2-rc.5"
         "1yx8sf4a6ljy88cygb719wvd71i0d620bagq49imz8mky911ifys"
         "node_modules/@deepseek-ai/dsh-client-ui-account-notifications")
   (list "@deepseek-ai/dsh-client-ui-action-cards" "0.2.2-rc.5"
         "0dn9dah1qmxv8sh1n20g7w174j5bd5wfmq96ikxrkh6r30s850l8"
         "node_modules/@deepseek-ai/dsh-client-ui-action-cards")
   (list "@deepseek-ai/dsh-client-ui-agent-preset" "0.2.2-rc.5"
         "0v9xm1mm6rh6zc9zd7hplgrmwlvhwyqkjdv716z64i36kni3j8ik"
         "node_modules/@deepseek-ai/dsh-client-ui-agent-preset")
   (list "@deepseek-ai/dsh-client-ui-agent-team" "0.2.2-rc.5"
         "1fc4s3bqicyj6py3is1z59zh5dvy4qgpv3cvprzjmy25bgff5rin"
         "node_modules/@deepseek-ai/dsh-client-ui-agent-team")
   (list "@deepseek-ai/dsh-client-ui-approval" "0.2.2-rc.5"
         "024k94jfdxdbx764nay2zn5q57zx0v28qr7f32dcq1zhf5wm9876"
         "node_modules/@deepseek-ai/dsh-client-ui-approval")
   (list "@deepseek-ai/dsh-client-ui-attachment" "0.2.2-rc.5"
         "06x8gfln4jxdd98ljyxgg8s33fgqja1clqd7i60lam4v5ygr4p5z"
         "node_modules/@deepseek-ai/dsh-client-ui-attachment")
   (list "@deepseek-ai/dsh-client-ui-brand-official" "0.2.2-rc.5"
         "185z6dm7wgar76s17ccw4i60j7a9abvq1jxyv25ch2862961vdmj"
         "node_modules/@deepseek-ai/dsh-client-ui-brand-official")
   (list "@deepseek-ai/dsh-client-ui-chat" "0.2.2-rc.5"
         "1h0hl322xzb1b3gwgkycilvz9vznhln6pga38fxnmwx9810dyzm6"
         "node_modules/@deepseek-ai/dsh-client-ui-chat")
   (list "@deepseek-ai/dsh-client-ui-commands" "0.2.2-rc.5"
         "1crrbzyqx56d3h0adjxvxj33gp79mwhrs7v1az8sqhxlvaq9wzxb"
         "node_modules/@deepseek-ai/dsh-client-ui-commands")
   (list "@deepseek-ai/dsh-client-ui-context-menu" "0.2.2-rc.5"
         "0fp7ma5fkbjyx39yg2d5zk0rbx7khk86ax094xz8min3idaipy5y"
         "node_modules/@deepseek-ai/dsh-client-ui-context-menu")
   (list "@deepseek-ai/dsh-client-ui-conversation" "0.2.2-rc.5"
         "0m4y8z0fckgwdypb1pipsibr0z98j1zirv3g7k1cahch44yci4qq"
         "node_modules/@deepseek-ai/dsh-client-ui-conversation")
   (list "@deepseek-ai/dsh-client-ui-cordis" "0.2.2-rc.5"
         "1pzddgxpydmi8rig8cl53vlb2dkd0rjblrqxwqlgc98kzcy85k9k"
         "node_modules/@deepseek-ai/dsh-client-ui-cordis")
   (list "@deepseek-ai/dsh-client-ui-creation-recommendations" "0.2.2-rc.5"
         "1rqnbj5zkq8xams1ym16nx0l83g48si0wsj3xsmx32fzmh63as52"
         "node_modules/@deepseek-ai/dsh-client-ui-creation-recommendations")
   (list "@deepseek-ai/dsh-client-ui-deliverables" "0.2.2-rc.5"
         "1amkv3qfvwv202dj1cw1wpnf223qsrv8ialmh87abn716xb8m8pa"
         "node_modules/@deepseek-ai/dsh-client-ui-deliverables")
   (list "@deepseek-ai/dsh-client-ui-directory-picker-browse" "0.2.2-rc.5"
         "0gsvm2dsbp3afjgmymfnsl4kfs978mlbdi3l46900bgv6srb2nzl"
         "node_modules/@deepseek-ai/dsh-client-ui-directory-picker-browse")
   (list "@deepseek-ai/dsh-client-ui-directory-picker-native" "0.2.2-rc.5"
         "1yv1alb86lx9vf3xqvslh0xcjr905il7cyjk3psnlh6jjs5l2l9n"
         "node_modules/@deepseek-ai/dsh-client-ui-directory-picker-native")
   (list "@deepseek-ai/dsh-client-ui-entry-customization" "0.2.2-rc.5"
         "0n22dg71k31anwb1x6bhk95z4dyfnh83g5r9dz2nh79l2p9jciw9"
         "node_modules/@deepseek-ai/dsh-client-ui-entry-customization")
   (list "@deepseek-ai/dsh-client-ui-file-actions" "0.2.2-rc.5"
         "0d87xiwb7l6vq761zric55i13b1vbc4v2azcdy0wrzgwz21aaimz"
         "node_modules/@deepseek-ai/dsh-client-ui-file-actions")
   (list "@deepseek-ai/dsh-client-ui-file-drag" "0.2.2-rc.5"
         "0cp151czla862zm577v3fy5m423iq85wz09cvkf7fwm727hfzlgl"
         "node_modules/@deepseek-ai/dsh-client-ui-file-drag")
   (list "@deepseek-ai/dsh-client-ui-goal" "0.2.2-rc.5"
         "0m4b9m40y951f0gcfgjdqd8613xf95wf8vbyazly9fzm56ln4wp4"
         "node_modules/@deepseek-ai/dsh-client-ui-goal")
   (list "@deepseek-ai/dsh-client-ui-input-trigger" "0.2.2-rc.5"
         "0rl701lmcylx3m0mnzf3cvsxaic153rx403ynfr7zh5abvj69nlw"
         "node_modules/@deepseek-ai/dsh-client-ui-input-trigger")
   (list "@deepseek-ai/dsh-client-ui-jobs" "0.2.2-rc.5"
         "0qwrxg1ckqxf5ba5g5p1kmhiv2r22lilcy00qxv3k0s6z8vcqbij"
         "node_modules/@deepseek-ai/dsh-client-ui-jobs")
   (list "@deepseek-ai/dsh-client-ui-layout" "0.2.2-rc.5"
         "16cdgj56ziypkf8im1kddcc8dsllb77d8kfpp9jyphm0v50r654q"
         "node_modules/@deepseek-ai/dsh-client-ui-layout")
   (list "@deepseek-ai/dsh-client-ui-message-feedback" "0.2.2-rc.5"
         "07xr14xiavcmqv50l7nbal5hchnff9w4fj3qg9jv1hyqxhj8fa9m"
         "node_modules/@deepseek-ai/dsh-client-ui-message-feedback")
   (list "@deepseek-ai/dsh-client-ui-model-selection" "0.2.2-rc.5"
         "1p873lfljqlvbfid654qm3kb61n1jl8wm6z3z7p64xw39iaiij58"
         "node_modules/@deepseek-ai/dsh-client-ui-model-selection")
   (list "@deepseek-ai/dsh-client-ui-open-in-app" "0.2.2-rc.5"
         "0k9hs6931173vcl70kb871vavijd179y89q9xr76ci0vplkbc87i"
         "node_modules/@deepseek-ai/dsh-client-ui-open-in-app")
   (list "@deepseek-ai/dsh-client-ui-permission-presets" "0.2.2-rc.5"
         "07r7nl9jiydmmpwbpyn3l78d58clq7rgi903ijwq4wgvg8b824dm"
         "node_modules/@deepseek-ai/dsh-client-ui-permission-presets")
   (list "@deepseek-ai/dsh-client-ui-plan" "0.2.2-rc.5"
         "0fb3wiy21gimb24zb9qn7g79pyhmdcxnk1v1jy5b88b4x7zcxawj"
         "node_modules/@deepseek-ai/dsh-client-ui-plan")
   (list "@deepseek-ai/dsh-client-ui-plugin-manager" "0.2.2-rc.5"
         "0glv4vvshvvzlhkqrcqrzk1clwjkdzbvsqvda69i8fdy2d15gxy3"
         "node_modules/@deepseek-ai/dsh-client-ui-plugin-manager")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-ui-plugin-manager/node_modules/zod")
   (list "@deepseek-ai/dsh-client-ui-plugin-market" "0.2.2-rc.5"
         "1yzjc8pvdanhq8mg2i0wr8c446qi7fld6z6jqa4rnxwb9rydgpcy"
         "node_modules/@deepseek-ai/dsh-client-ui-plugin-market")
   (list "@deepseek-ai/dsh-client-ui-plugin-recommendations" "0.2.2-rc.5"
         "0mgy68s1a2b4wy32s1idniscwnqv5mx4lfggz7rdqv6al48spyiv"
         "node_modules/@deepseek-ai/dsh-client-ui-plugin-recommendations")
   (list "@deepseek-ai/dsh-client-ui-reference" "0.2.2-rc.5"
         "16jw7429anx1vf95pq9p3zjpypfk7ih6zqrf6hnihga5vxkij27b"
         "node_modules/@deepseek-ai/dsh-client-ui-reference")
   (list "@deepseek-ai/dsh-client-ui-renderer" "0.2.2-rc.5"
         "0m4f2y3chzk1i1lhb6khdfx3m5cvm422fxljn55cpw21hwfdhj9n"
         "node_modules/@deepseek-ai/dsh-client-ui-renderer")
   (list "@deepseek-ai/dsh-client-ui-schedule" "0.2.2-rc.5"
         "1w09rqnwxb3qad1b0607lh8mw0chn2pz4f4qbz3whqz7d6ycgs6s"
         "node_modules/@deepseek-ai/dsh-client-ui-schedule")
   (list "@deepseek-ai/dsh-client-ui-secret-mask" "0.2.2-rc.5"
         "0yvjyijhjkj8hq7xi49p6pnziy10hg9fy76mc18qqmbfbirzqz52"
         "node_modules/@deepseek-ai/dsh-client-ui-secret-mask")
   (list "@deepseek-ai/dsh-client-ui-session" "0.2.2-rc.5"
         "19w19pl2azb31pl9p6qlz0zliciks4gfls26hz0pr5rvpv9lwjv0"
         "node_modules/@deepseek-ai/dsh-client-ui-session")
   (list "@deepseek-ai/dsh-client-ui-settings" "0.2.2-rc.5"
         "1h025msn3jzgjsgy7zv6ymy7kw3snlwn7fpqpma44gvyvpj7sicq"
         "node_modules/@deepseek-ai/dsh-client-ui-settings")
   (list "@deepseek-ai/dsh-client-ui-settings-account" "0.2.2-rc.5"
         "0d73w55qbxkf903sbb7nsb2sb1a3nrqqrhxahw5qwcfil8ql415q"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-account")
   (list "@deepseek-ai/dsh-client-ui-settings-agent-loop" "0.2.2-rc.5"
         "11anxwm8x7x4z2pfs8mbhnl29wh2wpxvxfrkxbgjr98pwhnfvnhi"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-agent-loop")
   (list "@deepseek-ai/dsh-client-ui-settings-general" "0.2.2-rc.5"
         "1d2npw0r5jm7dlnyp1qvm9y14d86w727fhi5lmmh4d4drhfy08yl"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-general")
   (list "@deepseek-ai/dsh-client-ui-settings-models" "0.2.2-rc.5"
         "1dw62rx9z4i92h61gq1sbavl2hlkim55f9xi2znks91p0pxfdcsc"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-models")
   (list "@deepseek-ai/dsh-client-ui-settings-plugin-inventory" "0.2.2-rc.5"
         "1sb6pfgjmrvncp6g6vrxw2hjxlgwhf71fpvab3rv3iq1qhjj1kwg"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-plugin-inventory")
   (list "@deepseek-ai/dsh-client-ui-settings-plugins" "0.2.2-rc.5"
         "1l9y9p6xlrxbiwi5hh28fvz8ln21cvgycbgq5fqx359iprvlwqfr"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-plugins")
   (list "@deepseek-ai/dsh-client-ui-settings-session-log" "0.2.2-rc.5"
         "1z74ijnjr2zw8x8cqxync30bjxrhc77pb3xpmr0hjqwfrszfz08v"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-session-log")
   (list "@deepseek-ai/dsh-client-ui-settings-shell" "0.2.2-rc.5"
         "0rq0n0a28irzy2838vdg2db8k54cxzrf5z3a2hfaxlj2vi1vqyrx"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-shell")
   (list "@deepseek-ai/dsh-client-ui-settings-subagent" "0.2.2-rc.5"
         "0k9sid16dxsypw4zi4hncvfrjn2w3k42x803cirn7s1hnnami96y"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-subagent")
   (list "@deepseek-ai/dsh-client-ui-settings-web-search" "0.2.2-rc.5"
         "1zdmg4nwj32xi34libc7f4hw53hhpd5g10kqg9hkaammb8s5xg27"
         "node_modules/@deepseek-ai/dsh-client-ui-settings-web-search")
   (list "@deepseek-ai/dsh-client-ui-shortcuts" "0.2.2-rc.5"
         "04np591rsjhr76c5dnh5ygfjhn9hai4ipa1b30nfn3lly8b8a2sd"
         "node_modules/@deepseek-ai/dsh-client-ui-shortcuts")
   (list "@deepseek-ai/dsh-client-ui-sidebar" "0.2.2-rc.5"
         "1nk0jygn3y4chb289khqp8n2kwyipqrkjisa0qrb4qn5fi6ya0vn"
         "node_modules/@deepseek-ai/dsh-client-ui-sidebar")
   (list "@deepseek-ai/dsh-client-ui-sidebar-browser" "0.2.2-rc.5"
         "1ykcm8mn9z5m0ybvky8amvxi49hgmkdwk1xhxm1fah84gxyrj80a"
         "node_modules/@deepseek-ai/dsh-client-ui-sidebar-browser")
   (list "@deepseek-ai/dsh-client-ui-sidebar-documentpreview" "0.2.2-rc.5"
         "164h97s004djr5slx62ra4q72ap2j5aiyw8ah0bb1954pgynx4l5"
         "node_modules/@deepseek-ai/dsh-client-ui-sidebar-documentpreview")
   (list "@deepseek-ai/dsh-client-ui-sidebar-files" "0.2.2-rc.5"
         "1rdycbryqh3rg3lq3ajx7mvhd749infamcccjqj6l9k9c1vv89sy"
         "node_modules/@deepseek-ai/dsh-client-ui-sidebar-files")
   (list "@deepseek-ai/dsh-client-ui-sidebar-right" "0.2.2-rc.5"
         "0bryb8l2snm8yiv025m6m1xgx5alrbjg8hd2d4yrn7h88l21bd8p"
         "node_modules/@deepseek-ai/dsh-client-ui-sidebar-right")
   (list "@deepseek-ai/dsh-client-ui-sidebar-terminal" "0.2.2-rc.5"
         "0c0094yc9ckigk41g2m0l1ay79mm2a2spxba3lfk691q61ys5za5"
         "node_modules/@deepseek-ai/dsh-client-ui-sidebar-terminal")
   (list "@deepseek-ai/dsh-client-ui-skill" "0.2.2-rc.5"
         "1c7689j0r25zavigkbzy80g3vqxcsaj3z189bm67jjc9qx8nm0vb"
         "node_modules/@deepseek-ai/dsh-client-ui-skill")
   (list "@deepseek-ai/dsh-client-ui-subagent" "0.2.2-rc.5"
         "1ixrnh65k6hxm1g2l526kjqhvlib81bi53icysbsr9808gkyr00h"
         "node_modules/@deepseek-ai/dsh-client-ui-subagent")
   (list "@deepseek-ai/dsh-client-ui-theme" "0.2.2-rc.5"
         "10ja31rd5vcgldbb8cw1i0kb9gvmk9gir1sj8y0zymkd5pywk0ib"
         "node_modules/@deepseek-ai/dsh-client-ui-theme")
   (list "@deepseek-ai/dsh-client-ui-tool" "0.2.2-rc.5"
         "1if0vkwn34xfifcqxaj1whlchgqmjfqxfqbsy9ispap837m8czj6"
         "node_modules/@deepseek-ai/dsh-client-ui-tool")
   (list "@deepseek-ai/dsh-client-ui-trajectory" "0.2.2-rc.5"
         "086z0dnhpm44ivk3442034andcavvxclc1cirzhdgvbw72xf5r24"
         "node_modules/@deepseek-ai/dsh-client-ui-trajectory")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-client-ui-trajectory/node_modules/zod")
   (list "@deepseek-ai/dsh-client-ui-user-questions" "0.2.2-rc.5"
         "0m0lvxy4nfdx7is50j224j7l985g0bx0yp345dxy35zr00q4sn6w"
         "node_modules/@deepseek-ai/dsh-client-ui-user-questions")
   (list "@deepseek-ai/dsh-client-ui-workflow-run" "0.2.2-rc.5"
         "02walclyj1x0hrngcx9wad5xlny9hmmsl518xqk82fia16acml1y"
         "node_modules/@deepseek-ai/dsh-client-ui-workflow-run")
   (list "@deepseek-ai/dsh-client-ui-workspace" "0.2.2-rc.5"
         "0giwsq4m3lkjgpi48hiyk41llwbrz0ibih0nnhvv0smz6g6j6y8s"
         "node_modules/@deepseek-ai/dsh-client-ui-workspace")
   (list "@deepseek-ai/dsh-cmdline" "0.2.2-rc.5"
         "0yp89syqlgndjqmjfsn5wwdbpvjghyznpq6449cfvs67mzf65ggw"
         "node_modules/@deepseek-ai/dsh-cmdline")
   (list "@deepseek-ai/dsh-command-compact" "0.2.2-rc.5"
         "1xnw5wvmf8g2jx1xfn2930l7pxbqdywm1spfwiw8bg9nz9zc6r0b"
         "node_modules/@deepseek-ai/dsh-command-compact")
   (list "@deepseek-ai/dsh-command-feedback" "0.2.2-rc.5"
         "0fn0pvdfjk07g3yajd8v84cvl71cjlilywsafzah8yvyh5g01q0j"
         "node_modules/@deepseek-ai/dsh-command-feedback")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-command-feedback/node_modules/zod")
   (list "@deepseek-ai/dsh-command-goal" "0.2.2-rc.5"
         "0kvxfwsxjbh2fwdqcyrspmgdz354968j5ma5if25dm538ndcz4v6"
         "node_modules/@deepseek-ai/dsh-command-goal")
   (list "@deepseek-ai/dsh-commands" "0.2.2-rc.5"
         "1lrnfyiyd82rliamivrr93nxzbzarq3jz4kwcs5w8xs5zs9zdimk"
         "node_modules/@deepseek-ai/dsh-commands")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-commands/node_modules/zod")
   (list "@deepseek-ai/dsh-compaction" "0.2.2-rc.5"
         "0mz22jz1wynlpf0w7a5malwcij7bld9gil291qa0jbxdm8s1npqz"
         "node_modules/@deepseek-ai/dsh-compaction")
   (list "@deepseek-ai/dsh-compaction-basic" "0.2.2-rc.5"
         "127fdzri8l4wlv8gqk0ip30n8lm7022fs7h07lpcq30wii386la4"
         "node_modules/@deepseek-ai/dsh-compaction-basic")
   (list "@deepseek-ai/dsh-compaction-image-offload" "0.2.2-rc.5"
         "0g724vg07k3cf8s5q5i43nw31i2a9lpmwzzv1pg6998snif8k62f"
         "node_modules/@deepseek-ai/dsh-compaction-image-offload")
   (list "@deepseek-ai/dsh-compaction-tool-result-pruner" "0.2.2-rc.5"
         "1bq956p3pqb5y3av4nyphb589781ybh6hsid7sxlyjn455kgi99p"
         "node_modules/@deepseek-ai/dsh-compaction-tool-result-pruner")
   (list "@deepseek-ai/dsh-computer-use" "0.2.2-rc.5"
         "0mpc50qmy1gzbbxlxapl4cd4ycvp88pjacnlsbjx2kvakri0imwc"
         "node_modules/@deepseek-ai/dsh-computer-use")
   (list "@deepseek-ai/dsh-config-editor" "0.2.2-rc.5"
         "0y3bbgl2fvx56hjchsazmss3nk7gl736497zmlhfivlv06p3j3hs"
         "node_modules/@deepseek-ai/dsh-config-editor")
   (list "@deepseek-ai/dsh-cordis-client-runner" "0.2.2-rc.5"
         "15g1cd75c1icqmwmr92h028vhwgsds4g9h08djyr7z4ylvlaf3lz"
         "node_modules/@deepseek-ai/dsh-cordis-client-runner")
   (list "@deepseek-ai/dsh-cordis-host-runner" "0.2.2-rc.5"
         "0fhjdvq5yc03fk3v984vjvza0wp9q9smg4d06icg79bz1gd5cj48"
         "node_modules/@deepseek-ai/dsh-cordis-host-runner")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-cordis-host-runner/node_modules/zod")
   (list "@deepseek-ai/dsh-creation-recommendations" "0.2.2-rc.5"
         "06hj1hdzcs1yain4q49f56dsq35backa639ipq96lv9c7380qphx"
         "node_modules/@deepseek-ai/dsh-creation-recommendations")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-creation-recommendations/node_modules/zod")
   (list "@deepseek-ai/dsh-credentials" "0.2.2-rc.5"
         "1jv3h64raxvwajaq8skz9fp3mj29anrnl1xi9n1p73cd9f91a060"
         "node_modules/@deepseek-ai/dsh-credentials")
   (list "@deepseek-ai/dsh-credentials-local" "0.2.2-rc.5"
         "0niv6xgcnk4madcybgd13wsm99akahw9ks2ywn7ldmfxwvlrnvj3"
         "node_modules/@deepseek-ai/dsh-credentials-local")
   (list "@deepseek-ai/dsh-cua" "0.2.2-rc.5"
         "12pjfk0l8bkgn268r0fqk6vm9id5v5c9wib2746shgs7a5jl1aad"
         "node_modules/@deepseek-ai/dsh-cua")
   (list "@deepseek-ai/dsh-cua-bundle" "0.2.2-rc.5"
         "0sh051lkdm4068qffm4sa0ysqbsas1p41bksxywryxhf2fhsf45j"
         "node_modules/@deepseek-ai/dsh-cua-bundle")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-cua/node_modules/zod")
   (list "@deepseek-ai/dsh-deepseek-account" "0.2.2-rc.5"
         "02ds1lgzdygc61ar81x22jsrbqzgwqici4yqa4fr59vxddsny9cn"
         "node_modules/@deepseek-ai/dsh-deepseek-account")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-deepseek-account/node_modules/zod")
   (list "@deepseek-ai/dsh-deepseek-chat-import" "0.2.2-rc.5"
         "1lpgrd3vc96ba2slpif3amsiyslxm9j7fzbhm8wip6wx8dw02jqc"
         "node_modules/@deepseek-ai/dsh-deepseek-chat-import")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-deepseek-chat-import/node_modules/zod")
   (list "@deepseek-ai/dsh-deepseek-llm-api-extensions" "0.2.2-rc.5"
         "0z7685lslgwpwrks5ynxink2gsral3l9835mc25qsrbsqfmd53s6"
         "node_modules/@deepseek-ai/dsh-deepseek-llm-api-extensions")
   (list "@deepseek-ai/dsh-deliverable-file-references" "0.2.2-rc.5"
         "0s1y4jnias4x6gy25b4z2gl8y6fwiwg37jq5wczi77qar34jnfyq"
         "node_modules/@deepseek-ai/dsh-deliverable-file-references")
   (list "@deepseek-ai/dsh-deque" "0.2.2-rc.5"
         "03a6idbzawpgj5djx68kxxsb8k2sgdafpqch30xlvhyq18sqz9w3"
         "node_modules/@deepseek-ai/dsh-deque")
   (list "@deepseek-ai/dsh-error" "0.2.2-rc.5"
         "1dzfsx591gq6l921hhm9xj2yf6xypam3sz4awp6vs4njpjais6bd"
         "node_modules/@deepseek-ai/dsh-error")
   (list "@deepseek-ai/dsh-experimental-api-speech-to-text" "0.2.2-rc.5"
         "0zkjkalnh5393j3cq88f5zsgj08wssdj1byn228n7i80sl8sqy7j"
         "node_modules/@deepseek-ai/dsh-experimental-api-speech-to-text")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-api-speech-to-text/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-auto-review" "0.2.2-rc.5"
         "0ay267alrm4yns4pw3as49yffa6hjbwmj5vby26kr3b23jxyg4q7"
         "node_modules/@deepseek-ai/dsh-experimental-auto-review")
   (list "@deepseek-ai/dsh-experimental-badge-skill-bundle" "0.2.2-rc.5"
         "0j07xqxr9zm5mmxrvz2g1xqn7rjc2zxaz650cakbz4kn81drydjk"
         "node_modules/@deepseek-ai/dsh-experimental-badge-skill-bundle")
   (list "@deepseek-ai/dsh-experimental-client-ui-cot-translation" "0.2.2-rc.5"
         "1pjkv2mfs8m6vi40252bwqkcsb3gb71zmxg5ibhp7y45jzi2dj3r"
         "node_modules/@deepseek-ai/dsh-experimental-client-ui-cot-translation")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-client-ui-cot-translation/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-client-ui-forge" "0.2.2-rc.5"
         "0rz5c8k0w95rapbkz2zg0wsnz2fkjdfxghdwa9q5d95hi3ljjl01"
         "node_modules/@deepseek-ai/dsh-experimental-client-ui-forge")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-client-ui-forge/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-client-ui-stats" "0.2.2-rc.5"
         "19c1q6a23r89dw7blfbgvs5wrqwlhhck0syq96jdq004r57al5c2"
         "node_modules/@deepseek-ai/dsh-experimental-client-ui-stats")
   (list "@deepseek-ai/dsh-experimental-client-ui-voice-input" "0.2.2-rc.5"
         "0jj4yf3s9yv36d1f6warlybm11dpim1aw2px1rn4n0bzybj45mpm"
         "node_modules/@deepseek-ai/dsh-experimental-client-ui-voice-input")
   (list "@deepseek-ai/dsh-experimental-cot-translation-bundle" "0.2.2-rc.5"
         "1gzryb8cn78gl7m2796l68sidj8nqnydl4v9xbzz5k1w61wqaqns"
         "node_modules/@deepseek-ai/dsh-experimental-cot-translation-bundle")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-cua-macos/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-forge" "0.2.2-rc.5"
         "1fri946fv56rc71xly0p0wvhj7l4byac8823439h6875jm5zmxpw"
         "node_modules/@deepseek-ai/dsh-experimental-forge")
   (list "@deepseek-ai/dsh-experimental-forge-bundle" "0.2.2-rc.5"
         "1z7n01rhqldvph0g1ad7rd9qqw2p44zyw885sz7cag2w4srxz786"
         "node_modules/@deepseek-ai/dsh-experimental-forge-bundle")
   (list "@deepseek-ai/dsh-experimental-forge-github" "0.2.2-rc.5"
         "0pnh4z6gr5949ls83310qnkqpa2xnlwq12s81n398iqpvxpznb51"
         "node_modules/@deepseek-ai/dsh-experimental-forge-github")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-forge-github/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-forge-session" "0.2.2-rc.5"
         "0am4skbjwwq4xcp1wzcwpv50ibcgzfxvxvyn1kva05590g85jn1n"
         "node_modules/@deepseek-ai/dsh-experimental-forge-session")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-forge-session/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-inspector" "0.2.2-rc.5"
         "0sv9cy90kyd2myy9x1my4m29qgrs6yz6ifyfv3r8sl0nj4g1ckxj"
         "node_modules/@deepseek-ai/dsh-experimental-inspector")
   (list "@deepseek-ai/dsh-experimental-inspector-profile" "0.2.2-rc.5"
         "1hqmh2d34nan30q6lk0fhxbz6nji60djp4911z4dya4q5r2pnnd3"
         "node_modules/@deepseek-ai/dsh-experimental-inspector-profile")
   (list "@deepseek-ai/dsh-experimental-liveshare" "0.2.2-rc.5"
         "14jyis9xfxi13bnz9rc2xxma59wdi75samgn5vbn4cw43fcjgdj3"
         "node_modules/@deepseek-ai/dsh-experimental-liveshare")
   (list "@deepseek-ai/dsh-experimental-liveshare-protocol" "0.2.2-rc.5"
         "10agk2m2gjv97x3l5iwcgw5z3h179wrm4jkvp6d425ppb37vaknl"
         "node_modules/@deepseek-ai/dsh-experimental-liveshare-protocol")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-liveshare/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-plugin-market-bundle" "0.2.2-rc.5"
         "16clgpx0cjfzvsnk5akafir6za6lvf8lxhyd6fv880gw64rx5qbp"
         "node_modules/@deepseek-ai/dsh-experimental-plugin-market-bundle")
   (list "@deepseek-ai/dsh-experimental-ralph-bundle" "0.2.2-rc.5"
         "1q7dgw3a8ymalz8k46mmc13ifdnb5i28znxn87c89ryvyfi229db"
         "node_modules/@deepseek-ai/dsh-experimental-ralph-bundle")
   (list "@deepseek-ai/dsh-experimental-session-inspector" "0.2.2-rc.5"
         "1y9pvivda91qjvj593lif3dc82w3iww1k4blyw76p6kr5m0alpgh"
         "node_modules/@deepseek-ai/dsh-experimental-session-inspector")
   (list "@deepseek-ai/dsh-experimental-session-search" "0.2.2-rc.5"
         "0p9d226lydz7hcind3dhi2as6l08sya6zbsiv7112i3mn7lhxchw"
         "node_modules/@deepseek-ai/dsh-experimental-session-search")
   (list "@deepseek-ai/dsh-experimental-session-titles-bundle" "0.2.2-rc.5"
         "0djf69w44z7ph1sq1al98c5w214qfly0qy6mn2n1r967h6vj6wql"
         "node_modules/@deepseek-ai/dsh-experimental-session-titles-bundle")
   (list "@deepseek-ai/dsh-experimental-speech-to-text" "0.2.2-rc.5"
         "0fsqlq5yyrj4l9pjxhgbmvl6m0rr0ch8nm9akdflkqzg89k2f7wr"
         "node_modules/@deepseek-ai/dsh-experimental-speech-to-text")
   (list "@deepseek-ai/dsh-experimental-speech-to-text-sensevoice" "0.2.2-rc.5"
         "1fh0hics73zvyadh1bi8kk5cg7h1y6ilvkd0yqbaszilz9wbdhs7"
         "node_modules/@deepseek-ai/dsh-experimental-speech-to-text-sensevoice")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-speech-to-text-sensevoice/node_modules/zod")
   (list "@deepseek-ai/dsh-experimental-terminal-bundle" "0.2.2-rc.5"
         "02l1lzaz056zynjbsgzwqvw4g5bya80qfbimdgi58dsyxds9vjn3"
         "node_modules/@deepseek-ai/dsh-experimental-terminal-bundle")
   (list "@deepseek-ai/dsh-experimental-tool-worktree" "0.2.2-rc.5"
         "0pj873xwag9bzrwg4gphql01d7q9zhl0f8rv2xic34dvyxsk18gp"
         "node_modules/@deepseek-ai/dsh-experimental-tool-worktree")
   (list "@deepseek-ai/dsh-experimental-translator" "0.2.2-rc.5"
         "0ddqpqg1zcp3bnkim81vg1kycb7rwmxfvrl3cdxa22wlkz20dmxg"
         "node_modules/@deepseek-ai/dsh-experimental-translator")
   (list "@deepseek-ai/dsh-experimental-voice-input-bundle" "0.2.2-rc.5"
         "1z7z14vwa0vagcl5pys8x4xln9k140y6brvhsn525khsp38j5841"
         "node_modules/@deepseek-ai/dsh-experimental-voice-input-bundle")
   (list "@deepseek-ai/dsh-experimental-worktree" "0.2.2-rc.5"
         "1fcapkn29b64y47kyjb3vx1glnyz1qjm1hzxb1jzsph4g92l5yfn"
         "node_modules/@deepseek-ai/dsh-experimental-worktree")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-experimental-worktree/node_modules/zod")
   (list "@deepseek-ai/dsh-file-reference" "0.2.2-rc.5"
         "10g8lrn1gzcs7jxi3z0b7zh2kqpylr0ivfmsdj7vmqc5xb4rv3vf"
         "node_modules/@deepseek-ai/dsh-file-reference")
   (list "@deepseek-ai/dsh-file-reference-local" "0.2.2-rc.5"
         "1rvj8p94x9i3sf4v97an00yh5bhd1sx01i6bgpsdhh0krfblaz6h"
         "node_modules/@deepseek-ai/dsh-file-reference-local")
   (list "@deepseek-ai/dsh-fs" "0.2.2-rc.5"
         "0hh4yy2pnwbniy63alxzbdanvms3fiy88g4r73fj4dvjh60j8nl6"
         "node_modules/@deepseek-ai/dsh-fs")
   (list "@deepseek-ai/dsh-fs-local" "0.2.2-rc.5"
         "05rq5hfmdvvqv4xmv6mvwihprxb4h2kv57mx8qy0g8wyg3r8i61h"
         "node_modules/@deepseek-ai/dsh-fs-local")
   (list "@deepseek-ai/dsh-fs-observation-policy" "0.2.2-rc.5"
         "091wbb4ya33ik72q24slbkzk7rnxcg2g11wvagshcdfnw95hy1g3"
         "node_modules/@deepseek-ai/dsh-fs-observation-policy")
   (list "@deepseek-ai/dsh-fs-patch" "0.2.2-rc.5"
         "035lrfa423c9v309hcyrms6b8kk14y8j0fbrzb0b8ikjv6xpm7gj"
         "node_modules/@deepseek-ai/dsh-fs-patch")
   (list "@deepseek-ai/dsh-fs-sandbox" "0.2.2-rc.5"
         "0pqj650mvdzg1asmwy4fdbmm59m2rl1jrvh2k72nvvqjj1whw5mx"
         "node_modules/@deepseek-ai/dsh-fs-sandbox")
   (list "@deepseek-ai/dsh-goal" "0.2.2-rc.5"
         "0i94pmk3r7y3vvi6klmdvnz6mhygwfygvssglahrrl8alq8wsl95"
         "node_modules/@deepseek-ai/dsh-goal")
   (list "@deepseek-ai/dsh-goal-round-driver" "0.2.2-rc.5"
         "0z6k6v0fw29m3xhqc1jhi337v81jzjh9bxh4lax2agp4pf51aga6"
         "node_modules/@deepseek-ai/dsh-goal-round-driver")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-goal/node_modules/zod")
   (list "@deepseek-ai/dsh-harness-dev-context" "0.2.2-rc.5"
         "0zb8y43283ri8fj5si25lc007wwjz12prfiliwgnjgi4fqq9gfw3"
         "node_modules/@deepseek-ai/dsh-harness-dev-context")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-harness-dev-context/node_modules/zod")
   (list "@deepseek-ai/dsh-headless" "0.2.2-rc.5"
         "0l7270bqifp5m4scb5l4i1ldb283gnab8299dca0rjx8wy4c2ipg"
         "node_modules/@deepseek-ai/dsh-headless")
   (list "@deepseek-ai/dsh-hmr" "0.2.2-rc.5"
         "0jq8wf7qshnfj9l7yncmrq0915ln9qlajvknrknhyrpd57lsfkw4"
         "node_modules/@deepseek-ai/dsh-hmr")
   (list "@deepseek-ai/dsh-home-paths" "0.2.2-rc.5"
         "0ccdcffpcs69bmz82qnxhwcxzv6bd3gzk5cqlvznqi8w4812nmrv"
         "node_modules/@deepseek-ai/dsh-home-paths")
   (list "@deepseek-ai/dsh-host-directory-picker" "0.2.2-rc.5"
         "0s36q5wk07xqmsx7z5aspaj5b9sd28i5f8vnw7jzxif1vjj9817y"
         "node_modules/@deepseek-ai/dsh-host-directory-picker")
   (list "@deepseek-ai/dsh-host-directory-picker-auto" "0.2.2-rc.5"
         "0xfsivdi1v0i9y3walscp8w39kh24f2x8p0vm9f7bggbjyp10mhq"
         "node_modules/@deepseek-ai/dsh-host-directory-picker-auto")
   (list "@deepseek-ai/dsh-host-directory-picker-browse" "0.2.2-rc.5"
         "0afpavyzsn9rxxx5c68x3baplf7kc2fs97bx316h8l5h1r291rb8"
         "node_modules/@deepseek-ai/dsh-host-directory-picker-browse")
   (list "@deepseek-ai/dsh-host-directory-picker-native" "0.2.2-rc.5"
         "1nlrx3m5pb6qz02gxjs29s7zj5h4qh0wldr42hzcv469935qwx88"
         "node_modules/@deepseek-ai/dsh-host-directory-picker-native")
   (list "@deepseek-ai/dsh-host-frontend-static" "0.2.2-rc.5"
         "1pk58ng9iv9fhbd27ndg1xa1ysmfidf8a1881ibjkwi11j5221pq"
         "node_modules/@deepseek-ai/dsh-host-frontend-static")
   (list "@deepseek-ai/dsh-host-open-in-app" "0.2.2-rc.5"
         "1aj1jffcw6j409556bivarzz39nd33yzgbljjznmcywgppplpkba"
         "node_modules/@deepseek-ai/dsh-host-open-in-app")
   (list "@deepseek-ai/dsh-host-plugin-inventory" "0.2.2-rc.5"
         "02y0a560zj4xls85hd43jvx6imgxqw0igd2b8l64xlgvhq7slbbd"
         "node_modules/@deepseek-ai/dsh-host-plugin-inventory")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-host-plugin-inventory/node_modules/zod")
   (list "@deepseek-ai/dsh-host-product-telemetry-otel" "0.2.2-rc.5"
         "1gwbca2nhbd02ldnvl5mn2aaa3r5lb19p7ki5ksfgw42ppl4c1iv"
         "node_modules/@deepseek-ai/dsh-host-product-telemetry-otel")
   (list "@deepseek-ai/dsh-host-webserver" "0.2.2-rc.5"
         "1vx823c1gf016slxv7fki6cwvs1md75m33cxk0nx96bwhd7jk67x"
         "node_modules/@deepseek-ai/dsh-host-webserver")
   (list "@deepseek-ai/dsh-http-proxy" "0.2.2-rc.5"
         "19788zizzffi3xamb81vk8zjz3dixdsi14j3fhzqj3kivknvcmvk"
         "node_modules/@deepseek-ai/dsh-http-proxy")
   (list "@deepseek-ai/dsh-jobs" "0.2.2-rc.5"
         "1nwif1f57mp5n1h61wxzhl2l06x5dbc0zxss1q68f3s89m1wzfl1"
         "node_modules/@deepseek-ai/dsh-jobs")
   (list "@deepseek-ai/dsh-jobs-local" "0.2.2-rc.5"
         "0l6crv18ifcibvz75i9hz31g7l406amwz240nq5h7bi83pfra490"
         "node_modules/@deepseek-ai/dsh-jobs-local")
   (list "@deepseek-ai/dsh-launch-environment" "0.2.2-rc.5"
         "1qidi1fa5h5n1pbhvi3d2wgidc3gcmc1lg0cm2k0a319sk0s6p0s"
         "node_modules/@deepseek-ai/dsh-launch-environment")
   (list "@deepseek-ai/dsh-lazy-require" "0.2.2-rc.5"
         "06xmq1pgh09zahbd9bhmjg964kmas2wnarrwfcmr7cvz1k4wybnv"
         "node_modules/@deepseek-ai/dsh-lazy-require")
   (list "@deepseek-ai/dsh-llm" "0.2.2-rc.5"
         "1xqkdssz2i1gcy3qlkfb9z4ha0nwr29c3p6ffx140lsgkk77zj9y"
         "node_modules/@deepseek-ai/dsh-llm")
   (list "@deepseek-ai/dsh-llm-deepseek" "0.2.2-rc.5"
         "015f1mj22kn3zhp7r9i3m37l0mgns5mjn8lz5f26dclip631yls9"
         "node_modules/@deepseek-ai/dsh-llm-deepseek")
   (list "@deepseek-ai/dsh-llm-deepseek-account" "0.2.2-rc.5"
         "0pf683n2w3ind5ba4lc0r9z41yxmm4ffj56aqkks1jb98r5c5i55"
         "node_modules/@deepseek-ai/dsh-llm-deepseek-account")
   (list "@deepseek-ai/dsh-llm-deepseek-api-key" "0.2.2-rc.5"
         "13as1wh378grc6ayfwbyjkn0qqwrg1k4i6nqqbb9sm8jbqjqdivr"
         "node_modules/@deepseek-ai/dsh-llm-deepseek-api-key")
   (list "@deepseek-ai/dsh-llm-pi-ai" "0.2.2-rc.5"
         "0sr8rnk16ijgqjacbscymql81q9409fxhb4bshql7knxpk67f06g"
         "node_modules/@deepseek-ai/dsh-llm-pi-ai")
   (list "@deepseek-ai/dsh-llm-retry" "0.2.2-rc.5"
         "15nqzlmp8ifcf2f53wdpdcs9cnynljc70mnxwjjx7h81670h7afh"
         "node_modules/@deepseek-ai/dsh-llm-retry")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-llm-retry/node_modules/zod")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-llm/node_modules/zod")
   (list "@deepseek-ai/dsh-mcp-client" "0.2.2-rc.5"
         "0zh9hlzxqcr9c0s64yjgmcyxg063rs8prbz9jsms4nhsz0b53fzm"
         "node_modules/@deepseek-ai/dsh-mcp-client")
   (list "@deepseek-ai/dsh-mcp-manager" "0.2.2-rc.5"
         "12ix3q9m5j76rn7l1zzz682240brv22zckb6xdxjr5nnggrav7c2"
         "node_modules/@deepseek-ai/dsh-mcp-manager")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-mcp-manager/node_modules/zod")
   (list "@deepseek-ai/dsh-mcp-resources" "0.2.2-rc.5"
         "1jc4a6r7qlm5y1mcbnkw77bjxbwp0qc61sb5yv2hy939fbyvy5l4"
         "node_modules/@deepseek-ai/dsh-mcp-resources")
   (list "@deepseek-ai/dsh-message-feedback" "0.2.2-rc.5"
         "028aa9imz3i5w6pmz5bmw5bmh82rijd6kmfpjbd1l59w6fqlsc1c"
         "node_modules/@deepseek-ai/dsh-message-feedback")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-message-feedback/node_modules/zod")
   (list "@deepseek-ai/dsh-message-quotes" "0.2.2-rc.5"
         "09zz5v4v5x06brs4vladbj65qrjh7ncx4q624nysicwmyxyg221q"
         "node_modules/@deepseek-ai/dsh-message-quotes")
   (list "@deepseek-ai/dsh-native-command" "0.2.2-rc.5"
         "0vn2ijfcp7lr9ac7b26sb9dmpxjv56ip4q480c31n91pk5kc5abq"
         "node_modules/@deepseek-ai/dsh-native-command")
   (list "@deepseek-ai/dsh-office-kit" "0.2.2-rc.5"
         "1gh95j8rvdniz2hryihgxyh4d8n34xf4vpl6vbnria75sjqdvb8y"
         "node_modules/@deepseek-ai/dsh-office-kit")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-office-kit/node_modules/zod")
   (list "@deepseek-ai/dsh-official-bundles" "0.2.2-rc.5"
         "083d9mkf40qspd1zfmlv24sg244afi3ynrh114g6d9zx7cnbqfzy"
         "node_modules/@deepseek-ai/dsh-official-bundles")
   (list "@deepseek-ai/dsh-otel" "0.2.2-rc.5"
         "180frivrh8gm149d03hbs2hsz1w1b24a24nv6ag7xnkp307z99qy"
         "node_modules/@deepseek-ai/dsh-otel")
   (list "@deepseek-ai/dsh-output-retention" "0.2.2-rc.5"
         "0dc6jx0mfws0q1miapfj1152a3n2ahiyl1iplsncr3jsjhk23x85"
         "node_modules/@deepseek-ai/dsh-output-retention")
   (list "@deepseek-ai/dsh-package-manifest" "0.2.2-rc.5"
         "0swvdgdk26v8xr7vp9zpbdbwm3bjnh8g8yg9yl5kha38dbfqhhxs"
         "node_modules/@deepseek-ai/dsh-package-manifest")
   (list "@deepseek-ai/dsh-permission-presets" "0.2.2-rc.5"
         "0lmvvivd9p83h38rj67x8gp05zbswrhrii2zjs4fqg84jcdpcvvj"
         "node_modules/@deepseek-ai/dsh-permission-presets")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-permission-presets/node_modules/zod")
   (list "@deepseek-ai/dsh-persona" "0.2.2-rc.5"
         "0pb6zqqlnbf59gc8n9y970pcwhdfpxi2zhvpn3rbpa6nkkmq5fmx"
         "node_modules/@deepseek-ai/dsh-persona")
   (list "@deepseek-ai/dsh-personalized-recommendations" "0.2.2-rc.5"
         "16c7693dhcx6bjg5mhr1g2yic982aj3qsq3bw2g6mn48ly46rdkd"
         "node_modules/@deepseek-ai/dsh-personalized-recommendations")
   (list "@deepseek-ai/dsh-plan-mode" "0.2.2-rc.5"
         "0nv8q70qgzprkbfj7k2s1gnjxyphbm1yv4dxdraxc88lsxl3596c"
         "node_modules/@deepseek-ai/dsh-plan-mode")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-plan-mode/node_modules/zod")
   (list "@deepseek-ai/dsh-plugin-detail" "0.2.2-rc.5"
         "128ajahhvw9178hf6v2qyxd8jdv39pcxblygzmgkbqf0fny5xpps"
         "node_modules/@deepseek-ai/dsh-plugin-detail")
   (list "@deepseek-ai/dsh-plugin-manager" "0.2.2-rc.5"
         "0qh9xfg8lv49824v5im5jayakfp2v6q2blckv38yymi5s2l9nsnr"
         "node_modules/@deepseek-ai/dsh-plugin-manager")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-plugin-manager/node_modules/zod")
   (list "@deepseek-ai/dsh-plugin-market" "0.2.2-rc.5"
         "0y4m7xhxr3bcinldc5h8xnlb1qsfh7rislbdqmxmf74hkrwqp8lp"
         "node_modules/@deepseek-ai/dsh-plugin-market")
   (list "@deepseek-ai/dsh-plugin-market-index" "0.2.2-rc.5"
         "0703gy5rrkcn2fvlsdfkng35lsw1pm337nbm2wfmdp7cy4wmxgg4"
         "node_modules/@deepseek-ai/dsh-plugin-market-index")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-plugin-market/node_modules/zod")
   (list "@deepseek-ai/dsh-plugin-package-inventory-deepseek" "0.2.2-rc.5"
         "1aarzs6m98ki64dcpg8jr3ly9jbsqaf4vka4b8p555sixjvzxamc"
         "node_modules/@deepseek-ai/dsh-plugin-package-inventory-deepseek")
   (list "@deepseek-ai/dsh-plugin-recommendations" "0.2.2-rc.5"
         "034h6mbm8sbrpq7zzca1mcyfdhpyfri2gxmygpvvlm870vs1pzxv"
         "node_modules/@deepseek-ai/dsh-plugin-recommendations")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-plugin-recommendations/node_modules/zod")
   (list "@deepseek-ai/dsh-ptc-runtime" "0.2.2-rc.5"
         "03lb19n516drplw2m6k8jgc9gn40671nlapk6g85hzb9k4x8pgkr"
         "node_modules/@deepseek-ai/dsh-ptc-runtime")
   (list "@deepseek-ai/dsh-ptc-runtime-node" "0.2.2-rc.5"
         "1wnhgbdpb9gxpdpzbmyhnphgzv9npjgk89ir84xri77f1jp6vdma"
         "node_modules/@deepseek-ai/dsh-ptc-runtime-node")
   (list "@deepseek-ai/dsh-pwsh-local" "0.2.2-rc.5"
         "075npf4zfh1g1dzn2rpv6hr69qrm87sy9vnsd7h62pal0snvka6w"
         "node_modules/@deepseek-ai/dsh-pwsh-local")
   (list "@deepseek-ai/dsh-pwsh-sandbox" "0.2.2-rc.5"
         "09p2ng1f292jga7ldklz06v866mirbvrqajq6kjzjyk594lnzgxq"
         "node_modules/@deepseek-ai/dsh-pwsh-sandbox")
   (list "@deepseek-ai/dsh-repeat-tool-reminder" "0.2.2-rc.5"
         "14h2nbznl1qdhx2l3j0dzqqlxhfbqcgy4qs9ff2sq2gqa0s104ik"
         "node_modules/@deepseek-ai/dsh-repeat-tool-reminder")
   (list "@deepseek-ai/dsh-sandbox" "0.2.2-rc.5"
         "0wh133ii4nn5c63l48yiyhs82ihbz1mbgxnyd76vy7118411cnk4"
         "node_modules/@deepseek-ai/dsh-sandbox")
   (list "@deepseek-ai/dsh-sandbox-local" "0.2.2-rc.5"
         "070yfvln6rw1zcsj2cfcwj7d796ihzp5bf037cwvd05d4zc9cy35"
         "node_modules/@deepseek-ai/dsh-sandbox-local")
   (list "@deepseek-ai/dsh-sandbox-policy" "0.2.2-rc.5"
         "1gv07mh4r17ackmi3p7x8wkwx77x9pd76avyl8h3pcvyv1k83zwn"
         "node_modules/@deepseek-ai/dsh-sandbox-policy")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-sandbox-policy/node_modules/zod")
   (list "@deepseek-ai/dsh-sandbox-windows-acl" "0.2.2-rc.5"
         "1hfv1a696jcxal0jnvc26ca1q4n441f2170nkc0kyyhi0j1y6ij1"
         "node_modules/@deepseek-ai/dsh-sandbox-windows-acl")
   (list "@deepseek-ai/dsh-schedule" "0.2.2-rc.5"
         "1qkb31vjnwc8j5m45y3472sd31pf9mi7l90n17fvlks08zib5i7n"
         "node_modules/@deepseek-ai/dsh-schedule")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-schedule/node_modules/zod")
   (list "@deepseek-ai/dsh-scope" "0.2.2-rc.5"
         "0fjbfnkqc8l44ann1wvvagf4hxnr3h4s2i4s2i740hjnpxvfp9ys"
         "node_modules/@deepseek-ai/dsh-scope")
   (list "@deepseek-ai/dsh-sdk-app" "0.2.2-rc.5"
         "0jhqz54sj5cprwp3prq89z4d8rf6c2xsqczw2hb25g85c90x7s9c"
         "node_modules/@deepseek-ai/dsh-sdk-app")
   (list "@deepseek-ai/dsh-sdk-jsonrpc-server" "0.2.2-rc.5"
         "16w2d9dfaxv5smlfzz9wyph0br835rrjpmjbyrfwxh1hrd2jaxp3"
         "node_modules/@deepseek-ai/dsh-sdk-jsonrpc-server")
   (list "@deepseek-ai/dsh-sdk-minimal" "0.2.2-rc.5"
         "1yncndn6gqv0bhfh2vd8yppxrqjxkd1clyiscf9fd0ymb4glrghk"
         "node_modules/@deepseek-ai/dsh-sdk-minimal")
   (list "@deepseek-ai/dsh-sdk-protocol" "0.2.2-rc.5"
         "1anvn8j9z63ikmgd413dldbz26cmg67s4rap9kzsn4gfh070pv1z"
         "node_modules/@deepseek-ai/dsh-sdk-protocol")
   (list "@deepseek-ai/dsh-session" "0.2.2-rc.5"
         "1cyxizg6c87fh7g4rl3zlizf74kf876iiz332vrfkb8xhd9xcaai"
         "node_modules/@deepseek-ai/dsh-session")
   (list "@deepseek-ai/dsh-session-checkpoint-policy" "0.2.2-rc.5"
         "0vhbhqvjdsvls9mcrgw67kiiv1l913023ircaxs3lcshq3dpz4yr"
         "node_modules/@deepseek-ai/dsh-session-checkpoint-policy")
   (list "@deepseek-ai/dsh-session-format" "0.2.2-rc.5"
         "0wdacmz5fp4i9lmyhiiza2hj57abb2iw5zqiyvk5w0nhnsd0wj8g"
         "node_modules/@deepseek-ai/dsh-session-format")
   (list "@deepseek-ai/dsh-session-format-catalog" "0.2.2-rc.5"
         "0ibz2walr4iyyid7a7xxlv96f3ihialwy0zyvhsl1mgbjqj4w0w4"
         "node_modules/@deepseek-ai/dsh-session-format-catalog")
   (list "@deepseek-ai/dsh-session-format-v0-to-v1" "0.2.2-rc.5"
         "1afrwin4fhkqjssvcm4r6bwis1hj196kc1552546a2g8rhyksd9j"
         "node_modules/@deepseek-ai/dsh-session-format-v0-to-v1")
   (list "@deepseek-ai/dsh-session-format-v1-to-v2" "0.2.2-rc.5"
         "01j84dzzyv4f26gzc7dca7nxcmwpkwmyfmpd68753yar375l9fh4"
         "node_modules/@deepseek-ai/dsh-session-format-v1-to-v2")
   (list "@deepseek-ai/dsh-session-format-v2-to-v3" "0.2.2-rc.5"
         "1vjh26fxkr66xvlfi6lz7s0q9214cblpbhsjw5qdig91g8cwjy21"
         "node_modules/@deepseek-ai/dsh-session-format-v2-to-v3")
   (list "@deepseek-ai/dsh-session-format-v3-to-v4" "0.2.2-rc.5"
         "14zddc3vcbbl7if6jmsi5wfh61m194f4crzpmb5vs7y1baf7xmlb"
         "node_modules/@deepseek-ai/dsh-session-format-v3-to-v4")
   (list "@deepseek-ai/dsh-session-log-deepseek" "0.2.2-rc.5"
         "1q05mm60gy4fg98y5m91pc1sv6dk219f4jk336syp0appg4chq22"
         "node_modules/@deepseek-ai/dsh-session-log-deepseek")
   (list "@deepseek-ai/dsh-session-log-export" "0.2.2-rc.5"
         "0ab8zqbjfycq0kds702blkjam9ah60n2kqvqlc87css0xhf2g0d1"
         "node_modules/@deepseek-ai/dsh-session-log-export")
   (list "@deepseek-ai/dsh-session-persistence" "0.2.2-rc.5"
         "1cjr0k5z6ix22snbhk40kbqlncf7xwq7i1nlrzbc0mn2mng6bby1"
         "node_modules/@deepseek-ai/dsh-session-persistence")
   (list "@deepseek-ai/dsh-session-persistence-jsonl" "0.2.2-rc.5"
         "177a575mb1zgmig33h8bs4sara6vz42619l4hzr9phcpf59mi9xk"
         "node_modules/@deepseek-ai/dsh-session-persistence-jsonl")
   (list "@deepseek-ai/dsh-session-projection" "0.2.2-rc.5"
         "0glps8cj53wadawr1hk31m7hh0bz0vbl774mzhh8w79940d4a1zm"
         "node_modules/@deepseek-ai/dsh-session-projection")
   (list "@deepseek-ai/dsh-session-projection-cache" "0.2.2-rc.5"
         "134v1vaq52iil2f5h36775zkv07sh2j1bzr8bwjap7lcz8w6za2k"
         "node_modules/@deepseek-ai/dsh-session-projection-cache")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-projection-cache/node_modules/zod")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-projection/node_modules/zod")
   (list "@deepseek-ai/dsh-session-query" "0.2.2-rc.5"
         "0zqxpk58w75wk9fj2z9x6j6ibp8fm3dq1cljrpnl1x5fx9glqzwg"
         "node_modules/@deepseek-ai/dsh-session-query")
   (list "@deepseek-ai/dsh-session-query-sqlite" "0.2.2-rc.5"
         "0vq8hsd5wbz242g2ak1j71s67ds28l1vrkylc12icl4vwg2rm250"
         "node_modules/@deepseek-ai/dsh-session-query-sqlite")
   (list "@deepseek-ai/dsh-session-reference" "0.2.2-rc.5"
         "032xzlmiaa6c5xdlwfs8ayylmmsn50rasjpxf3y47bfc1d8szy34"
         "node_modules/@deepseek-ai/dsh-session-reference")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-reference/node_modules/zod")
   (list "@deepseek-ai/dsh-session-stats" "0.2.2-rc.5"
         "0ca09bhb533ix1cwq2hndsvr7w38gb9xhhplgs75vdkw7f3kad9n"
         "node_modules/@deepseek-ai/dsh-session-stats")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-stats/node_modules/zod")
   (list "@deepseek-ai/dsh-session-telemetry" "0.2.2-rc.5"
         "1qkxqnya0d81dswr9wz5fghanvlb5ns982vg8x0mijyamcz4ms46"
         "node_modules/@deepseek-ai/dsh-session-telemetry")
   (list "@deepseek-ai/dsh-session-telemetry-otel" "0.2.2-rc.5"
         "07mxd9dqc19f58k4aav5bcdqdjg082gvx3qxhxnywvwhr4pnxybs"
         "node_modules/@deepseek-ai/dsh-session-telemetry-otel")
   (list "@deepseek-ai/dsh-session-title" "0.2.2-rc.5"
         "1k9c9iav7r9hr874n0biacwx5wfc04q63hvz8qam38pvz6ghm7ch"
         "node_modules/@deepseek-ai/dsh-session-title")
   (list "@deepseek-ai/dsh-session-title-all-prompts-llm" "0.2.2-rc.5"
         "1hp9g1vb62lnh36dlqjnbdyvqaz0rripqrnxzfjbz76zbvvrn99g"
         "node_modules/@deepseek-ai/dsh-session-title-all-prompts-llm")
   (list "@deepseek-ai/dsh-session-title-first-prompt-llm" "0.2.2-rc.5"
         "1dczgpc10fd7wqfa279n6jsryqhzrb2a20hf7x4gk9pfzgwz153y"
         "node_modules/@deepseek-ai/dsh-session-title-first-prompt-llm")
   (list "@deepseek-ai/dsh-session-title-llm" "0.2.2-rc.5"
         "13fki17cryb10rp8x3952yph3z44mlkcydbsm755xc0xqsdx2j1g"
         "node_modules/@deepseek-ai/dsh-session-title-llm")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-title/node_modules/zod")
   (list "@deepseek-ai/dsh-session-turn-outline" "0.2.2-rc.5"
         "0i2am0piz8pafrhryiabxj5v68ssaz7s0rvlkyiqx1zdf99zd8gf"
         "node_modules/@deepseek-ai/dsh-session-turn-outline")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-session-turn-outline/node_modules/zod")
   (list "@deepseek-ai/dsh-settings" "0.2.2-rc.5"
         "1zppl8w7anh8yzlac15spjjkq62zwn131g97vxfzpghhxngwqj7r"
         "node_modules/@deepseek-ai/dsh-settings")
   (list "@deepseek-ai/dsh-shell" "0.2.2-rc.5"
         "0hhd6yi562klx8c7zd3zkc5gsaqmva97g424lv946xr2p6a593ia"
         "node_modules/@deepseek-ai/dsh-shell")
   (list "@deepseek-ai/dsh-shell-env" "0.2.2-rc.5"
         "022l5r184klqn8aziwj56wzcy9grgg1vwk3v9xd8jfs16n5qpvyc"
         "node_modules/@deepseek-ai/dsh-shell-env")
   (list "@deepseek-ai/dsh-skill" "0.2.2-rc.5"
         "1bp7nn986vvdm2wnmmdcc5yx31cjw79yz8jl3l6y7mcaq9zgvbjk"
         "node_modules/@deepseek-ai/dsh-skill")
   (list "@deepseek-ai/dsh-skill-badge" "0.2.2-rc.5"
         "0jkamkv9n375nskax07gr88hc8cx9s6hl128mx2akih9xc8wa8ng"
         "node_modules/@deepseek-ai/dsh-skill-badge")
   (list "@deepseek-ai/dsh-skill-filesystem" "0.2.2-rc.5"
         "03qm2hn8zcr0ggzschfnlnkh7mbn8kxfaf8bbx29bb7wa8ys8xm2"
         "node_modules/@deepseek-ai/dsh-skill-filesystem")
   (list "@deepseek-ai/dsh-skill-office" "0.2.2-rc.5"
         "0s858pqgkacwv6hi3xbh4gk1d0szicfncb5l3zmcn3cbnkz1i74d"
         "node_modules/@deepseek-ai/dsh-skill-office")
   (list "@deepseek-ai/dsh-spill" "0.2.2-rc.5"
         "11l30a0divc488q8sbf7np0xv2la4bdbgc45f83x148bipw5xr9n"
         "node_modules/@deepseek-ai/dsh-spill")
   (list "@deepseek-ai/dsh-spill-local" "0.2.2-rc.5"
         "1sj32d56vp6zgqvbdcfkbs1fc5hc4fhc1x3iwl8wwr0mvf3pri3z"
         "node_modules/@deepseek-ai/dsh-spill-local")
   (list "@deepseek-ai/dsh-spill-policy" "0.2.2-rc.5"
         "1g51a4vdgzrcs8a1180bca1kh9by6i00n4d5y305i5jpwp87iklh"
         "node_modules/@deepseek-ai/dsh-spill-policy")
   (list "@deepseek-ai/dsh-storage" "0.2.2-rc.5"
         "1c9rlkcas024ivcngjcznqrd3g55skbhg29i2rn6wa0d27m3mbw3"
         "node_modules/@deepseek-ai/dsh-storage")
   (list "@deepseek-ai/dsh-storage-domain" "0.2.2-rc.5"
         "17rl5m6vbqzl0pkdkc8mlpw5kz0iy1hsq32m9d88ahadqy8yl0cq"
         "node_modules/@deepseek-ai/dsh-storage-domain")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-storage-domain/node_modules/zod")
   (list "@deepseek-ai/dsh-storage-json" "0.2.2-rc.5"
         "0nrrbrqja6smnc4ykmnyabla73dyk1cf1jmnqsm1s2l6yc0sr88c"
         "node_modules/@deepseek-ai/dsh-storage-json")
   (list "@deepseek-ai/dsh-subagent" "0.2.2-rc.5"
         "05y3ip6qspwr6bjyqrhrjhrgfkrddk7gj01j4ap7bk7xaqpmq8h9"
         "node_modules/@deepseek-ai/dsh-subagent")
   (list "@deepseek-ai/dsh-subagent-fork-in-process" "0.2.2-rc.5"
         "04l76v6nnarlkh6xhqixc5v9rj2w6q7c7s8x95x63z0jgv54rcx6"
         "node_modules/@deepseek-ai/dsh-subagent-fork-in-process")
   (list "@deepseek-ai/dsh-subagent-spawn-in-process" "0.2.2-rc.5"
         "0ssv3qrq4l5jzxxs66jnl935fbk7vr4c7b6f9c16k8ymqn7g5h8y"
         "node_modules/@deepseek-ai/dsh-subagent-spawn-in-process")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-subagent/node_modules/zod")
   (list "@deepseek-ai/dsh-subprocess" "0.2.2-rc.5"
         "0r2kciy5i4ydkc3d5hjjl8cjkrj4qnmb6lrqfyn2psski19v11nf"
         "node_modules/@deepseek-ai/dsh-subprocess")
   (list "@deepseek-ai/dsh-subprocess-local" "0.2.2-rc.5"
         "05mi4zmz4yr7faa10kvmxw0b3g86x25r2ppjj84lg9zvc9d015np"
         "node_modules/@deepseek-ai/dsh-subprocess-local")
   (list "@deepseek-ai/dsh-system-prompt" "0.2.2-rc.5"
         "0zfs5l9h8zxfy45gp7d60y522zl34l4zy6rlv9a5r8bzwsjibl6v"
         "node_modules/@deepseek-ai/dsh-system-prompt")
   (list "@deepseek-ai/dsh-terminal" "0.2.2-rc.5"
         "0mj06z7x8ymb3lkxf32h20ppn1rn8w9m7v5ba54m0bzjkyfh46gk"
         "node_modules/@deepseek-ai/dsh-terminal")
   (list "@deepseek-ai/dsh-terminal-bash" "0.2.2-rc.5"
         "1j9hp12pcd9lh86a6d2h5mjdpgi5vhzkh3sgwrqg1vsdi502mgpm"
         "node_modules/@deepseek-ai/dsh-terminal-bash")
   (list "@deepseek-ai/dsh-terminal-panel" "0.2.2-rc.5"
         "05n8npb3vgs2s1nyzj3ls5ydp9yh851zb5fzz7yv45alvmkf7qdh"
         "node_modules/@deepseek-ai/dsh-terminal-panel")
   (list "@deepseek-ai/dsh-time-context" "0.2.2-rc.5"
         "0gvadk433mqm89pqilwimy5fx3vkfbm9945fnibqd37b0z8382gj"
         "node_modules/@deepseek-ai/dsh-time-context")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-time-context/node_modules/zod")
   (list "@deepseek-ai/dsh-timeout" "0.2.2-rc.5"
         "0nwqg0rj5yajs0m4jknrw8xscsyvxvpa1fr6w6j373lzf5chk99f"
         "node_modules/@deepseek-ai/dsh-timeout")
   (list "@deepseek-ai/dsh-tmux-context" "0.2.2-rc.5"
         "06n5gd5sarbpzfa5hzaw0m8pjhilgwssg7m9sarb0sgg5rcm2x70"
         "node_modules/@deepseek-ai/dsh-tmux-context")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-tmux-context/node_modules/zod")
   (list "@deepseek-ai/dsh-token-meter" "0.2.2-rc.5"
         "11x03h23i1v3jdaw3gjw1kr4d37b2d7axa8j2gw9rkhikf3q9dja"
         "node_modules/@deepseek-ai/dsh-token-meter")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-token-meter/node_modules/zod")
   (list "@deepseek-ai/dsh-tool-agent-team" "0.2.2-rc.5"
         "0858h0283q8gv7191hm4z4jm8qadj7xrnsxsics22gnzv9arnfhi"
         "node_modules/@deepseek-ai/dsh-tool-agent-team")
   (list "@deepseek-ai/dsh-tool-ask-user" "0.2.2-rc.5"
         "1vvx1z0j2s396b7g2d9m1rg0z29638v9rckr8ffxbayp5djxrj13"
         "node_modules/@deepseek-ai/dsh-tool-ask-user")
   (list "@deepseek-ai/dsh-tool-bash" "0.2.2-rc.5"
         "1afgpwxginmxv2sccay712k058czixmq44hcnaqdmxj22kczyc6i"
         "node_modules/@deepseek-ai/dsh-tool-bash")
   (list "@deepseek-ai/dsh-tool-bash-persistent" "0.2.2-rc.5"
         "14vq64b2yza59b2dp5dhz9yv486yna208406gqkvi7fnr5a8vkf9"
         "node_modules/@deepseek-ai/dsh-tool-bash-persistent")
   (list "@deepseek-ai/dsh-tool-call-timeout-policy" "0.2.2-rc.5"
         "1mhmr345562wdsdvdl4p7r02kwdqlnja0m0fr1hk6ypq8kwrfr7i"
         "node_modules/@deepseek-ai/dsh-tool-call-timeout-policy")
   (list "@deepseek-ai/dsh-tool-cordis" "0.2.2-rc.5"
         "0xn1pp480c213xz1izxcz9qb61ms3sdv02hnn3f2sq3jp8bj5fws"
         "node_modules/@deepseek-ai/dsh-tool-cordis")
   (list "@deepseek-ai/dsh-tool-executor-native" "0.2.2-rc.5"
         "11w1rmym8b5c8g35v6qv4h3vikcx9crap75j6c6idcr0fr7bvwkk"
         "node_modules/@deepseek-ai/dsh-tool-executor-native")
   (list "@deepseek-ai/dsh-tool-executor-ptc" "0.2.2-rc.5"
         "0knhrzpja59r5fw9l6id3vmxniw956q96jbr9qqvr6p49rdmmyxa"
         "node_modules/@deepseek-ai/dsh-tool-executor-ptc")
   (list "@deepseek-ai/dsh-tool-fs" "0.2.2-rc.5"
         "19ywckbphj5al1nfiwbw3lf0xl0pj4s6x4wxlzhwpj3na3zzx5id"
         "node_modules/@deepseek-ai/dsh-tool-fs")
   (list "@deepseek-ai/dsh-tool-fs-search" "0.2.2-rc.5"
         "0pqhndkhax82x0hmfnni2zrmffck64sak4k21fj8s62gyjgcgbxf"
         "node_modules/@deepseek-ai/dsh-tool-fs-search")
   (list "@deepseek-ai/dsh-tool-goal" "0.2.2-rc.5"
         "1j20vcyxcap6r9z0mfrsclly3w7qnpm4g1hbrjqrq38zf74x15by"
         "node_modules/@deepseek-ai/dsh-tool-goal")
   (list "@deepseek-ai/dsh-tool-jobs" "0.2.2-rc.5"
         "1fj4hrd6grl1jx581pzi58jcccdq86mx4mw1mla0xhzncv9qaijz"
         "node_modules/@deepseek-ai/dsh-tool-jobs")
   (list "@deepseek-ai/dsh-tool-office" "0.2.2-rc.5"
         "1a4s8fzf7kcsgm1qrjyc4m83ban794gdy7j6p9mj6nzwbxhz9cwy"
         "node_modules/@deepseek-ai/dsh-tool-office")
   (list "@deepseek-ai/dsh-tool-present" "0.2.2-rc.5"
         "00bpzsmrpqxsh4jnfjfzq2l37634vmvrdc1nlhjq3262msppc5g0"
         "node_modules/@deepseek-ai/dsh-tool-present")
   (list "@deepseek-ai/dsh-tool-pwsh" "0.2.2-rc.5"
         "0zcviq61cv17m6f3khjd3wq035aw7qp7mml01gzjxcpmcv4bb7yb"
         "node_modules/@deepseek-ai/dsh-tool-pwsh")
   (list "@deepseek-ai/dsh-tool-pwsh-persistent" "0.2.2-rc.5"
         "00xdzkqav22vcccfdpx633ijc8h42libk5jjz31l4b95fqwgh8ry"
         "node_modules/@deepseek-ai/dsh-tool-pwsh-persistent")
   (list "@deepseek-ai/dsh-tool-ralph" "0.2.2-rc.5"
         "1x03ipjkzywcmryqayc25r9pzvf7l8x9vcj86fzyrybmrl0jfgx5"
         "node_modules/@deepseek-ai/dsh-tool-ralph")
   (list "@deepseek-ai/dsh-tool-schedule" "0.2.2-rc.5"
         "06ji71b8ll3wvy6ghcvfa6l48ky63r1ky93y24byw9yf2vgrb63n"
         "node_modules/@deepseek-ai/dsh-tool-schedule")
   (list "@deepseek-ai/dsh-tool-session-query" "0.2.2-rc.5"
         "0nwxji3pz8bwg40v69z9m3nyf6xqsfsg8g08p36y4x0n6fxq9igh"
         "node_modules/@deepseek-ai/dsh-tool-session-query")
   (list "@deepseek-ai/dsh-tool-skill" "0.2.2-rc.5"
         "158gvb2p53wjz2jhlx96nscha8ra9nv28jamsrirh43lv4qf8ky6"
         "node_modules/@deepseek-ai/dsh-tool-skill")
   (list "@deepseek-ai/dsh-tool-str-replace-editor" "0.2.2-rc.5"
         "1zp33cbcp9nja5p6yl0znfy9vzq0wbssrzfh7m9y65dkwni99sah"
         "node_modules/@deepseek-ai/dsh-tool-str-replace-editor")
   (list "@deepseek-ai/dsh-tool-subagent" "0.2.2-rc.5"
         "0ia80xcqh2dns24qrlrlmn6mbhgfp4h1j6v0khjcr2n17dy9qzh8"
         "node_modules/@deepseek-ai/dsh-tool-subagent")
   (list "@deepseek-ai/dsh-tool-subagent-control" "0.2.2-rc.5"
         "174sk9ay8j3cvx5aiybf09q73cpjpdi0470c3k1cp78s3k1sgsj9"
         "node_modules/@deepseek-ai/dsh-tool-subagent-control")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-tool-subagent/node_modules/zod")
   (list "@deepseek-ai/dsh-tool-terminal" "0.2.2-rc.5"
         "10dgmr75z9gpn4p7afd4xjxdbr7fylbfz4hx0j1hwmd6a6la6y9c"
         "node_modules/@deepseek-ai/dsh-tool-terminal")
   (list "@deepseek-ai/dsh-tool-todo" "0.2.2-rc.5"
         "1mz87lf7f3q0w7gqzyfn3ihgzs1s1s5cs00290amgmk71k8ksl2a"
         "node_modules/@deepseek-ai/dsh-tool-todo")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-tool-todo/node_modules/zod")
   (list "@deepseek-ai/dsh-tool-web" "0.2.2-rc.5"
         "1qsi4k3zxalag5v7fwrwcg63ykixm8320zaz51vdpjrz0j85lcki"
         "node_modules/@deepseek-ai/dsh-tool-web")
   (list "@deepseek-ai/dsh-tool-workflow" "0.2.2-rc.5"
         "0fryqqxmk0r867gffb89y27m40njv12j249l0yn3893cs33wlmkf"
         "node_modules/@deepseek-ai/dsh-tool-workflow")
   (list "@deepseek-ai/dsh-tool-working-directory" "0.2.2-rc.5"
         "198zigv1jx58scyqpjzy4h5lpyfmzn6pk7gw7f57yd0mjlqg5sxr"
         "node_modules/@deepseek-ai/dsh-tool-working-directory")
   (list "@deepseek-ai/dsh-tool-workspace-dependencies" "0.2.2-rc.5"
         "0d9jqiizz650xpa5pc6qnrbycl95y9pmrlz6q1sggsw0cbrwpd2f"
         "node_modules/@deepseek-ai/dsh-tool-workspace-dependencies")
   (list "@deepseek-ai/dsh-tools" "0.2.2-rc.5"
         "1wwwmdp6i7mv3055yrz9zxxpn6j8vy73mvi0yj9x6b8cinhv0ls6"
         "node_modules/@deepseek-ai/dsh-tools")
   (list "@deepseek-ai/dsh-typert-loader" "0.2.2-rc.5"
         "1l3v1il5adn0g54273qq941m68wwmln75jq7as3y49sn84104px0"
         "node_modules/@deepseek-ai/dsh-typert-loader")
   (list "@deepseek-ai/dsh-typert-protocol" "0.2.2-rc.5"
         "07f0n01zfyn0knis2vz1v97qvc81v1yilgn8b1s76nvc4cdrvc8g"
         "node_modules/@deepseek-ai/dsh-typert-protocol")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-typert-protocol/node_modules/zod")
   (list "@deepseek-ai/dsh-typert-registry" "0.2.2-rc.5"
         "0x7r739x2hzkdnqldqd50dxrwxbg4fzf10ghn7zhrdghncbyvnjd"
         "node_modules/@deepseek-ai/dsh-typert-registry")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-typert-registry/node_modules/zod")
   (list "@deepseek-ai/dsh-user-approval" "0.2.2-rc.5"
         "0qgqdlbz9cm5p1a4lvl0x7kfzh6r281ch7vxjk70bchrxzvxh5qk"
         "node_modules/@deepseek-ai/dsh-user-approval")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-user-approval/node_modules/zod")
   (list "@deepseek-ai/dsh-user-questions" "0.2.2-rc.5"
         "08qb4pc60z8392bpqbqbc7cbx1lg74v5dgqs3jqps7712wqh5wrr"
         "node_modules/@deepseek-ai/dsh-user-questions")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-user-questions/node_modules/zod")
   (list "@deepseek-ai/dsh-util-code-language" "0.2.2-rc.5"
         "0vk3xyvrrvaaz2m2mgia4m40dc18a8kspb6dwr0zq2qag725z2rc"
         "node_modules/@deepseek-ai/dsh-util-code-language")
   (list "@deepseek-ai/dsh-util-crypto" "0.2.2-rc.5"
         "0kz41z1kfsqbybncvhy3h227dxpz7s9g6mx9vs076kxnviyyvn64"
         "node_modules/@deepseek-ai/dsh-util-crypto")
   (list "@deepseek-ai/dsh-util-ripgrep" "0.2.2-rc.5"
         "0gmsz7kkqqz4xg3hh6rs53nbdaa0312mjzjdh3czx3b2hkkd60n9"
         "node_modules/@deepseek-ai/dsh-util-ripgrep")
   (list "@deepseek-ai/dsh-util-time" "0.2.2-rc.5"
         "0ydy35hgyn4hpd9d54dyyg92iqy84l55zc2xswv5hrj3wzr7gll5"
         "node_modules/@deepseek-ai/dsh-util-time")
   (list "@deepseek-ai/dsh-util-values" "0.2.2-rc.5"
         "0h3jdq2f4mayx2sm69wskw9d558ya8vajhjgqglz3j0v0fc2qsrn"
         "node_modules/@deepseek-ai/dsh-util-values")
   (list "@deepseek-ai/dsh-util-workspace-path" "0.2.2-rc.5"
         "06wa3ykqzr8j2ahpav5cccfgjv4wzip4msa4la301nf19cx4awnh"
         "node_modules/@deepseek-ai/dsh-util-workspace-path")
   (list "@deepseek-ai/dsh-web" "0.2.2-rc.5"
         "18ksx7lm2cvpk8j7q0bhpw3d087fhwwgsgi0jrlz56mbpwxjcp1m"
         "node_modules/@deepseek-ai/dsh-web")
   (list "@deepseek-ai/dsh-web-app" "0.2.2-rc.5"
         "10d11g74v72rmwzbp9yy7krnmvgp1b7d9pm7lz852n2fyk6jbk2b"
         "node_modules/@deepseek-ai/dsh-web-app")
   (list "@deepseek-ai/dsh-web-deepseek-api" "0.2.2-rc.5"
         "10imix897qx1rpg9azpj8diyvwbzdxmldwzkrmhjn6f2fz03vz84"
         "node_modules/@deepseek-ai/dsh-web-deepseek-api")
   (list "@deepseek-ai/dsh-web-fetch-http" "0.2.2-rc.5"
         "11l6n9qfmdf5s627q86szk7f3d814mk9zyiah93vjavmf20rm5gd"
         "node_modules/@deepseek-ai/dsh-web-fetch-http")
   (list "@deepseek-ai/dsh-web-frontend" "0.2.2-rc.5"
         "1rwpi5jqiljhinpmm4644w2qh29j7dnxs17ly1qxmfxv95nz3m2v"
         "node_modules/@deepseek-ai/dsh-web-frontend")
   (list "@deepseek-ai/dsh-web-search-deepseek" "0.2.2-rc.5"
         "1d73vh65r63wm0b7fhy39y8pr7c01g7zfvmlwkb12jirf8bk1b9p"
         "node_modules/@deepseek-ai/dsh-web-search-deepseek")
   (list "@deepseek-ai/dsh-win32-process" "0.2.2-rc.5"
         "0m6wsjnb1cyp32x1aglbw7lnzd2g94980wk6mwpfripfyirkwid6"
         "node_modules/@deepseek-ai/dsh-win32-process")
   (list "@deepseek-ai/dsh-workflow" "0.2.2-rc.5"
         "181iq2d4awg33wv307b4gxmdnmwlkbv2a5kapj21ixfqfrckc9sk"
         "node_modules/@deepseek-ai/dsh-workflow")
   (list "@deepseek-ai/dsh-workflow-ptc" "0.2.2-rc.5"
         "158bk166lcnx5ps1pkraxkha25hy0421nfcx51pjw49qby4myfap"
         "node_modules/@deepseek-ai/dsh-workflow-ptc")
   (list "@deepseek-ai/dsh-working-directory" "0.2.2-rc.5"
         "103ix124jx8ri6imqkhfig0wwhwlmifckkywzqcbm5nay20snfnh"
         "node_modules/@deepseek-ai/dsh-working-directory")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-working-directory/node_modules/zod")
   (list "@deepseek-ai/dsh-workspace" "0.2.2-rc.5"
         "009kl8yn9lpxqjl44ysmszvby0dz53rckrnb561zzga4asy1spaf"
         "node_modules/@deepseek-ai/dsh-workspace")
   (list "@deepseek-ai/dsh-workspace-changes" "0.2.2-rc.5"
         "1ixjbchyxbnzy9ivghw2bchz7lmg61xj05ms31kqc84iagzxw08v"
         "node_modules/@deepseek-ai/dsh-workspace-changes")
   (list "zod" "4.6.6"
         "0fg0g5dxvd51qf9wyyb9rnrikqn186xhy405sljvnb6819i5699i"
         "node_modules/@deepseek-ai/dsh-workspace/node_modules/zod")
   (list "@deepseek-ai/libreoffice-kit" "0.2.3"
         "1ikpk54mwjmz4zygg7cjg7qaq46h50ca4pprpwb7f88r33jxi6p3"
         "node_modules/@deepseek-ai/libreoffice-kit")
   (list "@deepseek-ai/libreoffice-kit-wasm" "0.2.3"
         "0qp28jmw97pjswdwqdmrgiqpkmkffq50jpcb3bwrmlf9bbzgcpzw"
         "node_modules/@deepseek-ai/libreoffice-kit-wasm")
   (list "fflate" "0.8.2"
         "1p21s6c9kk613jzyqjxzw49s6y5xqzzg5xr964z5x3pww9hm1zb1"
         "node_modules/@deepseek-ai/libreoffice-kit/node_modules/fflate")
   (list "@deepseek-ai/node-addon-system" "0.1.2"
         "0vn3j68y3zjq59mix5wk61qcf7747vmp4awgp1paz88yrfq0nyil"
         "node_modules/@deepseek-ai/node-addon-system")
   (list "@deepseek-ai/node-addon-system-linux-x64" "0.1.2"
         "086c26k464rrykv18s1bwypcrcfx6na7nv7rs7zw6cr1xqdpgyvp"
         "node_modules/@deepseek-ai/node-addon-system-linux-x64")
   (list "@deepseek-ai/schemastery" "3.19.0"
         "1q1r7r8g1k76zssp2c1cla2psb30ds62blfqqnbk8fds58aww0pp"
         "node_modules/@deepseek-ai/schemastery")
   (list "@earendil-works/pi-ai" "1.9.1"
         "0xaxfi9n4z1hknymyikz3x60zl33gfz81g0kfm16xx647m8c9ac3"
         "node_modules/@earendil-works/pi-ai")
   (list "@earendil-works/pi-schema" "1.9.1"
         "0h2fv4q2a2gq7xzv6yy18b51s8h3cziss4fyif4d1rq32z32s3dh"
         "node_modules/@earendil-works/pi-schema")
   (list "@earendil-works/pi-telemetry" "1.9.1"
         "0fic9l0mr07rqq9x5ms5cva30gfb3bslw9h6si3ym1vw7kfk0b05"
         "node_modules/@earendil-works/pi-telemetry")
   (list "@emnapi/runtime" "1.11.3"
         "0jaykdkjap399v92d0krwrc6y068vkxmr6jzsqv18mcbl09qksz6"
         "node_modules/@emnapi/runtime")
   (list "@eslint-community/regexpp" "4.12.4"
         "0cq6ddanf4drzd129741bcc829wgf5sci7y8k5r478hbb2i8hk6w"
         "node_modules/@eslint-community/regexpp")
   (list "@google/genai" "3.6.1"
         "1fg96v2qxi1mkr4yw1yrgh84lw4i1knsc2iwdrcmndijbasyx77b"
         "node_modules/@google/genai")
   (list "@img/colour" "1.1.0"
         "1cc55mq08pxqx9vnd1151kh4n076g6jl52ddj5qn9f6l6fng6bbc"
         "node_modules/@img/colour")
   (list "@img/sharp-libvips-linux-x64" "1.3.4"
         "02fiy5sqsbdpncgpyvdbxw59sycjs2in1yykl2b2r0n87xqwnwg3"
         "node_modules/@img/sharp-libvips-linux-x64")
   (list "@img/sharp-linux-x64" "0.35.5"
         "0d1kxab6lxaffqjbz197l4ch0kacb9dxwmd3hrvc0i1jbll8frsm"
         "node_modules/@img/sharp-linux-x64")
   (list "@img/sharp-wasm32" "0.35.5"
         "0f5vwnzz0dpfj8c14vff0bg4nvg1c8w5lf2kgfrdglhs7vsvv2n6"
         "node_modules/@img/sharp-wasm32")
   (list "@joplin/turndown-plugin-gfm" "1.0.71"
         "1fiy66rblfb5w0ky8yd9wj9lgy2mqw4vcl3l4whdc3gygifa1xrw"
         "node_modules/@joplin/turndown-plugin-gfm")
   (list "@js-temporal/polyfill" "0.5.1"
         "1qxkwrxid345y6ckkixsp3kvpjgs5n2pgj9hzlys6mcacyjlv6n9"
         "node_modules/@js-temporal/polyfill")
   (list "@keyv/serialize" "1.1.1"
         "0rhkz6a2w2n3clr555fpnhlnaf0m54x8qrffly27rvzds7vssc2p"
         "node_modules/@keyv/serialize")
   (list "@koromix/koffi-linux-x64" "3.1.1"
         "1zniacwn5f5c3161n8zx1p5zra68k82havbxnym598w2caj3hh0b"
         "node_modules/@koromix/koffi-linux-x64")
   (list "@mixmark-io/domino" "2.3.0"
         "0drnpm5dj430qdk09djd1wl86mvnng1dpsq3g9davi32p3y7wa3p"
         "node_modules/@mixmark-io/domino")
   (list "@modelcontextprotocol/client" "2.2.0"
         "0j0l3gnkzag5cx74xy4xdfrsq78sxnlqa5j5agl5a812bw2cjwq3"
         "node_modules/@modelcontextprotocol/client")
   (list "@modelcontextprotocol/core" "2.2.0"
         "1j4dpj59b7snam59b96gfi0f7c5a0hchqhl988h5nfvdnia1nhgb"
         "node_modules/@modelcontextprotocol/core")
   (list "@opentelemetry/api" "1.9.1"
         "1liwcywxmyr0f8byvpdxwgm9h8ax74d16jngfczd5b3m8ypazqhi"
         "node_modules/@opentelemetry/api")
   (list "@opentelemetry/api-logs" "0.222.0"
         "0b3b50778rhddynrb7knagynhzlfwi1mhwv457j7df5b9g9c812p"
         "node_modules/@opentelemetry/api-logs")
   (list "@opentelemetry/core" "2.11.0"
         "1hgkpq0d02ll9gks5sbsz4dyxjrz4x9k7kxsh725mpx1s9cfm3q0"
         "node_modules/@opentelemetry/core")
   (list "@opentelemetry/otlp-exporter-base" "0.222.0"
         "01nbs22xmg2j6bhi4qgn8bkb1hbcdkkrkc8028jggrldlh4140ba"
         "node_modules/@opentelemetry/otlp-exporter-base")
   (list "@opentelemetry/otlp-transformer" "0.222.0"
         "1mbww2ha3hmn6nrl6azxpw1sbdlwhni3gmlsdn8pck28mcrhhb39"
         "node_modules/@opentelemetry/otlp-transformer")
   (list "@opentelemetry/resources" "2.11.0"
         "155jjr1hggb6x5rf2ijbj410frda5dnl71ls0x16q57clh17j05g"
         "node_modules/@opentelemetry/resources")
   (list "@opentelemetry/sdk-logs" "0.222.0"
         "095pvmq4a02rpsa1krk9d93f1z7fsfqzr98kx0vqnjjlmwdwzlq0"
         "node_modules/@opentelemetry/sdk-logs")
   (list "@opentelemetry/sdk-metrics" "2.11.0"
         "0zwgqpc6s2kgrf5b9xdb6gqjr6kxjqh3lww0qvyafbbx7ycnrx2x"
         "node_modules/@opentelemetry/sdk-metrics")
   (list "@opentelemetry/sdk-trace" "2.11.0"
         "1nzh71r4ir5k5ykg15jmnvga3bnc005hxpf0xrn1i9nsxn15wwld"
         "node_modules/@opentelemetry/sdk-trace")
   (list "@opentelemetry/semantic-conventions" "1.45.0"
         "1zjmx26d8m9vrfrxjdlsf931h4jgxz1pizrqgjzzkvviaymk82cg"
         "node_modules/@opentelemetry/semantic-conventions")
   (list "@protobufjs/aspromise" "1.1.2"
         "06f1w67bgnw3zr7hbhv0yfbzz5mwbqsnc1jyri5zmwh9ha5qfh80"
         "node_modules/@protobufjs/aspromise")
   (list "@protobufjs/base64" "1.1.2"
         "0shs0f28zn7q7vprwlh6kzfrnmsg2h94rhyzii3i4ma4w7k6wznn"
         "node_modules/@protobufjs/base64")
   (list "@protobufjs/codegen" "2.0.5"
         "009sl5cds5r1ikixc091pib9mvysiscl3a2h4hxa5jqv4b8zxfi0"
         "node_modules/@protobufjs/codegen")
   (list "@protobufjs/eventemitter" "1.1.1"
         "0z3r58vyqxn745pq700l9w1l1gif6n785ldd3lf7fbh6ny6bjdjm"
         "node_modules/@protobufjs/eventemitter")
   (list "@protobufjs/fetch" "1.1.1"
         "0s3jicdxhgqjsrdi18qvpgvp6fzbiqsz4f82ig1y3g6ycaf1sj2l"
         "node_modules/@protobufjs/fetch")
   (list "@protobufjs/float" "1.0.2"
         "0bbivv9vgs7myqayb6akklb35470lvkahlidc1abg09jsl9ddcr0"
         "node_modules/@protobufjs/float")
   (list "@protobufjs/path" "1.1.2"
         "131jr8ykzasqh4hjg7r15mnyirxqafxs4da5fgakcg0p23llwdnc"
         "node_modules/@protobufjs/path")
   (list "@protobufjs/pool" "1.1.0"
         "00r7ffp1skf16ad4dzl2z2ffzhrwl3vyj6mzqb8wgll2fb9dn8gp"
         "node_modules/@protobufjs/pool")
   (list "@protobufjs/utf8" "1.1.2"
         "0zfa7ymbgkz6wwwi90yaxh1k3qrhchff4ns138sx8lxvwm4cwasi"
         "node_modules/@protobufjs/utf8")
   (list "@sec-ant/readable-stream" "0.4.1"
         "19jxad9wmfj36zyvpick8wdb6hrnzx9r4w893gqgvrrqd54xhm7w"
         "node_modules/@sec-ant/readable-stream")
   (list "@sindresorhus/is" "7.2.0"
         "0m5fvvpy3dc3i4zafd8zkz770p4cjp727jy4z1x6dg2ww64ym8iw"
         "node_modules/@sindresorhus/is")
   (list "@sindresorhus/merge-streams" "4.0.0"
         "1ggy58pn5rwvswrxgn0dkg1brm6md3nkzciqxdc8mplqgzmbpqsn"
         "node_modules/@sindresorhus/merge-streams")
   (list "@smithy/core" "3.42.0"
         "1vysmd9hgr62ng077g3wvrd2v8g724l9m9fpil4jjl102f6aw2d5"
         "node_modules/@smithy/core")
   (list "@smithy/credential-provider-imds" "4.6.0"
         "1n3gjw7wqr87mnb9zac6b45bra50s204dghlb8q0khr29iw0a7ba"
         "node_modules/@smithy/credential-provider-imds")
   (list "@smithy/fetch-http-handler" "5.8.1"
         "06a2zc3hxyn3x9lwjmrwplk0vnh7jmlls67ks08rsp22aimdpyw6"
         "node_modules/@smithy/fetch-http-handler")
   (list "@smithy/node-http-handler" "4.12.1"
         "1swfrzyf91lxpmzzqymvwplsh8nsi1dgpi7bbw4nvqfyzccmkl79"
         "node_modules/@smithy/node-http-handler")
   (list "@smithy/signature-v4" "5.7.6"
         "14kgi1j5dz8zx8xm1h0z34sbbsp0745vkqqlpdaj16zyhzmwbda3"
         "node_modules/@smithy/signature-v4")
   (list "@smithy/types" "4.21.0"
         "0gga0i2g377rpydvry4aj2ns9bazyb3bsq10ksfpd1ckpv9gv0rk"
         "node_modules/@smithy/types")
   (list "@standard-schema/spec" "1.1.0"
         "1byfgh3b6ngdj4vba2jw48bk9wl6gjqc7y2hshcba2i8prl75jx7"
         "node_modules/@standard-schema/spec")
   (list "@swc/helpers" "0.5.24"
         "0chfwl9q4b0y32b0yi2q4fi3dgjgcwkn3r6d7b8bnp0j8bjdhw9b"
         "node_modules/@swc/helpers")
   (list "@types/http-cache-semantics" "4.2.0"
         "0si8d9ad5sxflhq7cj292pf3kmmvb79p3awkn0qa158zmpcaswv5"
         "node_modules/@types/http-cache-semantics")
   (list "@types/node" "26.6.12"
         "1hkwvnr2nq986ci193j56cfy54q4x4458kjwifyx27hrna7jb5bg"
         "node_modules/@types/node")
   (list "@types/retry" "0.12.0"
         "1j7qm574gpf1favz78qzn79ky5g6xbflkwwz3f8wps51mdsxp5vw"
         "node_modules/@types/retry")
   (list "@vscode/ripgrep" "1.18.0"
         "0sch4j3s7ky7yyb54x51lfbh66idnn1na8hvf8asl776ifbwh4kd"
         "node_modules/@vscode/ripgrep")
   (list "@vscode/ripgrep-linux-x64" "1.18.0"
         "02aadf6rzqyvacg1axlykpls47kwf3byr7m0x672b74zw8jnxh4c"
         "node_modules/@vscode/ripgrep-linux-x64")
   (list "@xterm/addon-serialize" "0.14.0"
         "1yxvqm0w28j0j2zxfkv6l6b70al154n0iz738s21gin97n9918pr"
         "node_modules/@xterm/addon-serialize")
   (list "@xterm/headless" "6.0.0"
         "12npqip9wr7xjlvb7xbxm90wvbga8rvw3j2ppmnfzrvl2q5rgr07"
         "node_modules/@xterm/headless")
   (list "acorn" "8.19.0"
         "1bzs7fyn2xj7gkqklyxg38y0khhix4fxw7dz701s4aqzz8gx5yn6"
         "node_modules/acorn")
   (list "acorn-walk" "8.3.5"
         "1kgzsfj2lq2clmdyfy71k65fghgz6ihkr6lnnaprbb2qgirzzqjf"
         "node_modules/acorn-walk")
   (list "agent-base" "9.0.0"
         "17x8rcirms5s8d21m7ldrfzkn3nvx3c6prhxk54npy2gjb7gwq93"
         "node_modules/agent-base")
   (list "ajv" "8.20.0"
         "1cz7yr42yf4kb0znhwyxslqrxqcr2j5z0538zdgcrf5vjflb7w5j"
         "node_modules/ajv")
   (list "argparse" "2.0.1"
         "133jjyhcr25rf4vy7bca7x06dfmsyy819s1kbbyfc5c2zi3ki417"
         "node_modules/argparse")
   (list "base64-js" "1.5.1"
         "118a46skxnrgx5bdd68ny9xxjcvyb7b1clj2hf82d196nm2skdxi"
         "node_modules/base64-js")
   (list "bignumber.js" "9.3.1"
         "10ifa4ic5in9v44xgafclh1fxi5py4pyvamdp56gcrhf57m47agm"
         "node_modules/bignumber.js")
   (list "birpc" "4.2.0"
         "0vgbxgcwkzrgz5sj8h270r1wcnxwk89hpdc0y52b187m6xr24sby"
         "node_modules/birpc")
   (list "bowser" "2.15.1"
         "1ydd8882927nag6gbnr4f84rr73gn0b6nspdql6lr32rahj6qxb2"
         "node_modules/bowser")
   (list "brotli" "1.3.3"
         "096v5fggvvbm1849k7bcidi7s8i1zplik4cswkz9bpv3c87jcz1w"
         "node_modules/brotli")
   (list "buffer-equal-constant-time" "1.0.1"
         "0np7kzq65a7yvs7ch5vrhm6i9ayv7v3lqspdaiw3w422wdcm2icg"
         "node_modules/buffer-equal-constant-time")
   (list "bundle-name" "4.1.1"
         "1nink3irr7aaw9yrrpkb5mzkaw7yzgiyf968h2iq2ss5px9hs47n"
         "node_modules/bundle-name")
   (list "byte-counter" "0.1.0"
         "1gl2q906gzcardwjwbl63m31grmjvbvxh43r8p2rj2s31j2g1cbi"
         "node_modules/byte-counter")
   (list "bytes" "3.1.2"
         "10f5wgg4izi14lc425v7ljr1ayk28ycdjckfxpm4bnj0bankfpl3"
         "node_modules/bytes")
   (list "cacheable-lookup" "7.0.0"
         "1l4jrm1iw3a88b68q12jk6n9d0vbsl3852sakyrjzmjjdqwq2dwl"
         "node_modules/cacheable-lookup")
   (list "cacheable-request" "13.0.19"
         "09mp2fkyik65wp8djzj1qw3ns9w0kvakg5sibsfp32g17lachaj1"
         "node_modules/cacheable-request")
   (list "chokidar" "5.0.0"
         "1qzmyw8jg7gr3zj0f593phii9p4yqiy58g5b6g3q5r3ysnkpxl25"
         "node_modules/chokidar")
   (list "clone" "2.1.2"
         "0gg90kb5jpm6bcmqfhvmfbx8dralysv5v9ph8b38a89ni9hkmxkx"
         "node_modules/clone")
   (list "commander" "15.1.0"
         "1psvqp0h27q0m9n8bgz2ni71nknqd248b253q64wil7n4jiid3rh"
         "node_modules/commander")
   (list "compressible" "2.0.18"
         "1mjr4010mlv5qim0n2by0gz5wiayscy7anaf712q19i4ha79syx5"
         "node_modules/compressible")
   (list "compression" "1.8.2"
         "19ip2l0r2rl4as0kp97q2bpj0hh2lgydph6g70w8sinn38q6rr0m"
         "node_modules/compression")
   (list "negotiator" "0.6.5"
         "0wlsf6mj18qzpcv3jypym1n35gkm2rhl1r8dkg367cs8iqdhzcsf"
         "node_modules/compression/node_modules/negotiator")
   (list "content-type" "2.1.0"
         "0n6pa2s08s6fibxay10y4lk5sb2bw32l5a9s4vfrcypqvpjqx827"
         "node_modules/content-type")
   (list "cross-spawn" "7.1.2"
         "00f1cipnj5w6kf3q2qziv4gaq5w2h16kqq33ml62ahrqxwx5a404"
         "node_modules/cross-spawn")
   (list "data-uri-to-buffer" "4.0.1"
         "18a22rwk14m78xxhh8kkqkhp9651ghpy3xrgavxjj2sxfwdjnx55"
         "node_modules/data-uri-to-buffer")
   (list "debug" "2.6.9"
         "160wvc74r8aypds7pym3hq4qpa786hpk4vif58ggiwcqcv34ibil"
         "node_modules/debug")
   (list "decompress-response" "10.0.0"
         "0xfb48c2pxyq7ayrr3g5gcdrdn17p5kpcjagf4bn08366mg645hv"
         "node_modules/decompress-response")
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
   (list "destroy" "1.2.0"
         "1a6gf6hn9zc4g6v3dqdcsc3v1n22qbv1s5xmdakljjgmdkl2gzcd"
         "node_modules/destroy")
   (list "detect-libc" "2.1.2"
         "09wlldyqvhf2w7q4xcch4xh6pvldy7c2vbx83m48dzvcq07yq397"
         "node_modules/detect-libc")
   (list "dfa" "1.2.0"
         "1b935a6x35pvn4rw723ps9pxzsnv2xdnk3q2jwnsmdks60xfp0fp"
         "node_modules/dfa")
   (list "diff" "9.0.0"
         "13xmnf3hr0qm51rz1ak2x381xmgi2d0dspg2frsn152mr4ivz65q"
         "node_modules/diff")
   (list "ecdsa-sig-formatter" "1.0.11"
         "1zj8r1gp6vg3as5d0qs2qsycn0qwwkjaaj5n7cn7f514zx6vjz28"
         "node_modules/ecdsa-sig-formatter")
   (list "ee-first" "1.1.1"
         "175r500n567a04qmswzw5hkgdnika3dvn63n284jlar2gvmyhj2i"
         "node_modules/ee-first")
   (list "encodeurl" "2.0.3"
         "1kv37a6g1v1x0rcqq69433g3pwc0p83s1rznx42bjn6m3p9bggh3"
         "node_modules/encodeurl")
   (list "escape-html" "1.0.3"
         "0rh35dvab1wbp87dy1m6rynbcb9rbs5kry7jk17ixyxx7if1a0d1"
         "node_modules/escape-html")
   (list "etag" "1.8.1"
         "1bqgznlsrqcmxnhmnqkhwzcrqfaalxmfxzly1ikaplkkm5w6ragn"
         "node_modules/etag")
   (list "eventsource" "3.0.7"
         "14hw12k1s7h7bdh5x7sdlx4ic9p4dw6mb7ppbafb6nbf36xx8qkw"
         "node_modules/eventsource")
   (list "eventsource-parser" "3.1.1"
         "1v9niv3704fq0s4l1dpkp2zxncpb9i0p6gny8yn7dspcdk5a1824"
         "node_modules/eventsource-parser")
   (list "execa" "10.2.1"
         "1ah29i3lvq2jlxhq2cbc7xlj0nxmvynlj4kgir0pq5mbi59sa5fc"
         "node_modules/execa")
   (list "extend" "3.0.2"
         "1ckjrzapv4awrafybcvq3n5rcqm6ljswfdx97wibl355zaqd148x"
         "node_modules/extend")
   (list "fast-deep-equal" "3.1.3"
         "13vvwib6za4zh7054n3fg86y127ig3jb0djqz31qsqr71yca06dh"
         "node_modules/fast-deep-equal")
   (list "fast-uri" "3.1.9"
         "0ppfm5ljwmjah3mkigahq7s14mvzc83fhf5dngksl40invvnfnjg"
         "node_modules/fast-uri")
   (list "fetch-blob" "3.2.0"
         "0lhcwk678vgadhilyfjmx5im77y55c52i37080icwzwplic0vgsa"
         "node_modules/fetch-blob")
   (list "fflate" "0.8.4"
         "0ln90q9i9h6yyf04jsjaxqpkwhqqkq8awq2ah7z8m9nnpcmjlx7v"
         "node_modules/fflate")
   (list "figures" "6.1.0"
         "1z0xwlwg029qbdrfvawjhh4b995px8b848qxc7sxv498fxf1byrh"
         "node_modules/figures")
   (list "fontkit" "2.0.4"
         "023sg69ifnppqr48a1k567jrg0bjf02ybzsbmcbcwgzkb98sk1pn"
         "node_modules/fontkit")
   (list "form-data-encoder" "4.1.0"
         "0wajiyv2pnggza5g7wmdlksm2am45z0hkpqfm2nsjmwa3swcz0fn"
         "node_modules/form-data-encoder")
   (list "formdata-polyfill" "4.0.10"
         "1sc7hip8lwxbz2jg2k0snyqqwb4s8087kdj11zyz0cza710kpxqz"
         "node_modules/formdata-polyfill")
   (list "fresh" "2.0.0"
         "1mvs4wihlr6bw05h7q12771qrkwrssm26bk80ysv4qjzn1x3j25d"
         "node_modules/fresh")
   (list "gaxios" "7.3.1"
         "174rd4f5jpx4axq1n3vqdl64wfi5w9hx8nvjkhpwj4ah8cxlr723"
         "node_modules/gaxios")
   (list "agent-base" "7.1.4"
         "0zmmkk3xhnkwb6djnvri7zyxllsdz5aa5w83x7afi959d0badm3x"
         "node_modules/gaxios/node_modules/agent-base")
   (list "debug" "4.4.3"
         "19z48fpic8jbb2833gh3bviylzp9512i2dsqhxd91s3fjjfarhc9"
         "node_modules/gaxios/node_modules/debug")
   (list "https-proxy-agent" "7.0.6"
         "1q603cjw6z348j2i7k7s5zb3kp91hi9lml298bv84214wpl8j3wn"
         "node_modules/gaxios/node_modules/https-proxy-agent")
   (list "ms" "2.1.3"
         "1ii24v83yrryzmj9p369qxmpr53337kkqbdaklpmbv9hwlanwqgn"
         "node_modules/gaxios/node_modules/ms")
   (list "gcp-metadata" "8.1.2"
         "156v633mndhk6r6c7102idkkdian7irr3lpca90hfp3md34g5hzr"
         "node_modules/gcp-metadata")
   (list "get-stream" "9.0.1"
         "1ii445ia39i2qlcavinywlw0qx9k3ggkcabps00qzqqcfdnnyrwf"
         "node_modules/get-stream")
   (list "google-auth-library" "10.9.1"
         "0yijnnlxqhw8iypc3jqpr7923f6nb0j7g8cfb9w2gsi8ajw315a9"
         "node_modules/google-auth-library")
   (list "google-logging-utils" "1.1.3"
         "1g8bjykjsax507xazrgsz23qspq2237c1hkgfaz98grk9q6ir4is"
         "node_modules/google-logging-utils")
   (list "got" "14.6.6"
         "0xiisawzzh3rdfnsaj2k4kzzpzfakg6q2fjgzd8qz93v98x6q89j"
         "node_modules/got")
   (list "hosted-git-info" "9.0.3"
         "0wxnrvdfn0sm0kfg3ama55xii7rsf3ak9jy2hb264qizb7x1rfmm"
         "node_modules/hosted-git-info")
   (list "http-cache-semantics" "4.3.0"
         "1vlkwlpzq9wh9vvbvxy2ik91cyir9df2n3igbvd58yaq25m1wpnp"
         "node_modules/http-cache-semantics")
   (list "http-errors" "2.0.1"
         "0qbc38g805qi9bcywg082sz8kdgxkq4fssgjlfcrc1xg3fqvnqmd"
         "node_modules/http-errors")
   (list "http-proxy-agent" "9.1.0"
         "0vd7jypljz7ak2zy5hlrgagq8qvxys3pvc6nhkg9pgpa6z2z3329"
         "node_modules/http-proxy-agent")
   (list "debug" "4.4.3"
         "19z48fpic8jbb2833gh3bviylzp9512i2dsqhxd91s3fjjfarhc9"
         "node_modules/http-proxy-agent/node_modules/debug")
   (list "ms" "2.1.3"
         "1ii24v83yrryzmj9p369qxmpr53337kkqbdaklpmbv9hwlanwqgn"
         "node_modules/http-proxy-agent/node_modules/ms")
   (list "http2-wrapper" "2.2.4"
         "03gq3syd1bb0sz3w36c45a8pdmwgvgc5ic248z2ir8gx4lgfi3zp"
         "node_modules/http2-wrapper")
   (list "https-proxy-agent" "9.1.0"
         "1va0x7fvaa15xfnxk3zcbb5f8iymrdfkgklnhd76m48qsaw8cpzh"
         "node_modules/https-proxy-agent")
   (list "debug" "4.4.3"
         "19z48fpic8jbb2833gh3bviylzp9512i2dsqhxd91s3fjjfarhc9"
         "node_modules/https-proxy-agent/node_modules/debug")
   (list "ms" "2.1.3"
         "1ii24v83yrryzmj9p369qxmpr53337kkqbdaklpmbv9hwlanwqgn"
         "node_modules/https-proxy-agent/node_modules/ms")
   (list "human-signals" "8.0.1"
         "1xnl55qynw3yl5q89bqchsf1nrasbjjv6v15c3gc6s9x07cpwfdj"
         "node_modules/human-signals")
   (list "inherits" "2.0.4"
         "1bxg4igfni2hymabg8bkw86wd3qhhzhsswran47sridk3dnbqkfr"
         "node_modules/inherits")
   (list "ipaddr.js" "2.5.0"
         "1hr6ls6ig4svfihz9zyiqw9zi61dl1jjf39gc5hvysf85klplvsq"
         "node_modules/ipaddr.js")
   (list "is-docker" "3.0.0"
         "1vnxw8y4p31nx66rbgxhd40jc5zx8akmcf7fpl3gy7n84l5hn8qs"
         "node_modules/is-docker")
   (list "is-in-ssh" "1.0.0"
         "0m6r0p35lv8prm60i7sivbz3606yhsbjv3s0pmqqvzjl33j9l5fd"
         "node_modules/is-in-ssh")
   (list "is-inside-container" "1.0.0"
         "0yz0fbbkypqsx5d5cls1ik8928zkqhwl2kcp4iv7bi2g8fw9bpnv"
         "node_modules/is-inside-container")
   (list "is-plain-obj" "4.1.0"
         "1xr1ws5y464sf7if4zrk0fjxws4p1xwwx05h541mdkdpg97qf7f7"
         "node_modules/is-plain-obj")
   (list "is-stream" "4.0.1"
         "06cd55gjr6kbjwr0hryvmkiqdac4cxf7lfmk42hllcnph7aarx5q"
         "node_modules/is-stream")
   (list "is-unicode-supported" "2.1.0"
         "0qnkzlhkxra98ahzbpcr0w3sd2h22wrffn26gg5zjbz61r0c09jr"
         "node_modules/is-unicode-supported")
   (list "is-wsl" "3.1.1"
         "1cifp5r1mabbd24d1b81xgnh7dy0js7vwnx3hyj6iry2jsbkzygh"
         "node_modules/is-wsl")
   (list "isexe" "2.0.0"
         "0nc3rcqjgyb9yyqajwlzzhfcqmsb682z7zinnx9qrql8w1rfiks7"
         "node_modules/isexe")
   (list "jose" "6.3.1"
         "1yzg88c3qwkxwn7mgfgxwyd4j9z4sb01snl0sanqcgp7ij3adwh2"
         "node_modules/jose")
   (list "js-tokens" "4.0.0"
         "0lrw3qvcfmxrwwi7p7ng4r17yw32ki7jpnbj2a65ddddv2icg16q"
         "node_modules/js-tokens")
   (list "js-yaml" "4.3.3"
         "0g7vc7vhqhvsks4gynvqbk5rjaw9fa3vyhkxfxqyg4k577nls858"
         "node_modules/js-yaml")
   (list "jsbi" "4.3.2"
         "13ipid9zf0f5iwjfnyjz656z7pnd95blkjpaf03hlh0gix41678k"
         "node_modules/jsbi")
   (list "json-bigint" "1.0.0"
         "1dh3z67vh5084b07y8sklacnidzrddkqjjbc3kz6rcygaclm0ksc"
         "node_modules/json-bigint")
   (list "json-schema-to-ts" "3.1.1"
         "0r639hff6d5z17lzkzqb0c8p1blpl97ssi7nx59qgjis8m74xwzn"
         "node_modules/json-schema-to-ts")
   (list "json-schema-traverse" "1.0.0"
         "08cvg5wysj4r0ax2lvhx7j74l7da8w75klz5pmsc57zj5mi24ch2"
         "node_modules/json-schema-traverse")
   (list "jwa" "2.0.1"
         "079lm1m5malvssgz4lxiqvp300gpq6wpmygknvqx5jdxzgwhrg68"
         "node_modules/jwa")
   (list "jws" "4.0.1"
         "04ifx47v412kfslgqgl7shj9im3wivl3f2p3r0311kpq4yq5yfpd"
         "node_modules/jws")
   (list "keyv" "5.6.0"
         "1q776734yr255pp2aby789nz4hr4ak5x2hb14qsw3bfshdy2p66v"
         "node_modules/keyv")
   (list "koffi" "3.1.1"
         "05rvw2lhs2l2483hpysdz33ni1g1kgh9rws0zrnd2mfiynawpqyn"
         "node_modules/koffi")
   (list "long" "5.3.2"
         "09kbcinla92p75h69i90v5n730wxfaxl34z5r597vpvkcx33w0v8"
         "node_modules/long")
   (list "lowercase-keys" "3.0.0"
         "0w8fkm177ilnwxwvqv4r1xyisnalgv0y3fj0wz4v0w8jvj784mmc"
         "node_modules/lowercase-keys")
   (list "lru-cache" "11.6.0"
         "0kfkh111v3zvs3diza35v5m63acgh8rcgqspw9i48v9bxb3w9l42"
         "node_modules/lru-cache")
   (list "mime-db" "1.54.0"
         "0864s7g498w1f95yvgq0ayqlgpb8x49jfb80qmcbvsnhcm70a89b"
         "node_modules/mime-db")
   (list "mime-types" "3.0.2"
         "1b6j7px7npv0gli3v249m5a1rc2m8x3qxxpva23zy0y3af1x579g"
         "node_modules/mime-types")
   (list "mimic-response" "4.0.0"
         "1ssc0ya79dym26l97r94qa91khyivn5jnww9p8cg9bkagr6hz4qd"
         "node_modules/mimic-response")
   (list "minisearch" "7.2.0"
         "12i1w0w5csh6i1vg7y3h1fja83ibg7q98wkqhyrxcrgalck82fyb"
         "node_modules/minisearch")
   (list "ms" "2.0.0"
         "1jrysw9zx14av3jdvc3kywc3xkjqxh748g4s6p1iy634i2mm489n"
         "node_modules/ms")
   (list "negotiator" "1.1.0"
         "1m6fj8fixhv6hcjnfipsal14h82zh6ipzjgaln4r39lyna1s5b84"
         "node_modules/negotiator")
   (list "node-addon-api" "7.1.1"
         "10hzqyn8vxz16gmh4hwdxzw3kn83krkypc0wgb8hqz4pbb8ma15i"
         "node_modules/node-addon-api")
   (list "node-addon-native-custom-loader" "0.1.10"
         "13vmb2nk24sr3ffwlgwnfbk89fxhq44dkq8k271kazz6bx0gb1j9"
         "node_modules/node-addon-native-custom-loader")
   (list "node-addon-require-builtin" "0.1.10"
         "0n7fp8608mdsrszjnmjwd90isgabxfqn86pc999v7qslr2fn2hdy"
         "node_modules/node-addon-require-builtin")
   (list "node-addon-require-builtin-linux-x64-gnu" "0.1.10"
         "0390xnjwln9b32i0n6zywprmngw7q87n6vcqwiapj9amszy7klrp"
         "node_modules/node-addon-require-builtin-linux-x64-gnu")
   (list "node-domexception" "1.0.0"
         "0wf9c2mxlzvr2cjwdlg1kgml40idsdyccaswp03pi2ch909k98pb"
         "node_modules/node-domexception")
   (list "node-fetch" "3.3.2"
         "1ardip9x9gicwpbpv1nqw7f8cdngcg0ydy2l9dmjg3rz6q7gjnk1"
         "node_modules/node-fetch")
   (list "node-pty" "1.2.0-beta.15"
         "1ic95zycsd9qvajh777ljlk5hxjm2cni590pcbvyyxg07w6chjhi"
         "node_modules/node-pty")
   (list "normalize-url" "8.1.1"
         "0isjqkfk0mcz4hccnvd7036v1p3pxxhiaq5lw3bba6459jgq98kk"
         "node_modules/normalize-url")
   (list "npm-run-path" "6.0.0"
         "1pwdj6ghn661hpb4clp3bd5p4lmgcwdz484dkyjg4vm4wfikl5l2"
         "node_modules/npm-run-path")
   (list "path-key" "4.0.0"
         "19s9y2rp8b9wvbccpawvx895d69pam72r1vdvgma51h9k8n9m8mf"
         "node_modules/npm-run-path/node_modules/path-key")
   (list "on-finished" "2.4.2"
         "108sbpq5qy0g880wglwl1sr5fls1lib5skxvfp9dzwg9ajhcrxy9"
         "node_modules/on-finished")
   (list "on-headers" "1.1.0"
         "0962avqk7n8jxzghmi2q8h3wabr5riwvnlln4bs44m4n95wlf897"
         "node_modules/on-headers")
   (list "open" "11.0.4"
         "0740ci54m96m8v17v4mag560xynq8qmzx0dyjcvp0waxglsbjn25"
         "node_modules/open")
   (list "openai" "7.59.0"
         "1afvlip452zb8xvxmcb2ica8xqn7a4l06av20afgqznix35fl7bz"
         "node_modules/openai")
   (list "p-cancelable" "4.0.1"
         "1fbcmr8hinjjfg0ckn01g78pk5vbxpcj1q6cqkvhgrnrflp97hz0"
         "node_modules/p-cancelable")
   (list "p-limit" "7.3.3"
         "1xrj4im7p3x7fgg6kzj6a8kpg65spjpcxzw9x9zlbcidp0q21pmf"
         "node_modules/p-limit")
   (list "p-retry" "4.6.2"
         "0n5mgwrr69i01n5y8ah793dcyphjcrmbw7jzx3lj0cfyhjs2n491"
         "node_modules/p-retry")
   (list "pako" "0.2.9"
         "17ydqdhy9g76ppkbg0lgkk9837vkpga6gzw8w0m04mfinzqik4sa"
         "node_modules/pako")
   (list "parse-ms" "4.0.0"
         "0s7vnwlhl2513zvff5f21qml9yz3ds24z6gyz4k9vkbv7wcpxg5b"
         "node_modules/parse-ms")
   (list "parseurl" "1.3.3"
         "06h2bx1rilkdir3v9jlg94r1q2fn895s0vxjjs0wx5z027x4pvsn"
         "node_modules/parseurl")
   (list "partial-json" "0.1.7"
         "08k35xv5dhx2k0mlamp1yl5qzyfrjrvw6d2gl8ngn9fwdznzxsih"
         "node_modules/partial-json")
   (list "path-key" "3.1.1"
         "14kvp849wnkg6f3dqgmcb73nnb5k6b3gxf65sgf0x0qlp6n9k2ab"
         "node_modules/path-key")
   (list "picocolors" "1.1.1"
         "1nc2z3w16wpz2840srcwyxd747khwfvh66yigyrpwywn0wldpbnk"
         "node_modules/picocolors")
   (list "picomatch" "4.0.7"
         "1a20wz4mq49bigbh7dszhyaxz7d6358gv521izy9zgfdwcxlcyv9"
         "node_modules/picomatch")
   (list "pkce-challenge" "5.0.2"
         "1ilxf1mf5hgm3ngwnc17mv90x0kv1lrrflb4mwknz7hxjkrhpmy3"
         "node_modules/pkce-challenge")
   (list "powershell-utils" "0.2.1"
         "0x97l9agkdxxnvb53b4f7sbkqf1vz9p1x9a9hq0q6h1qjr78fy9j"
         "node_modules/powershell-utils")
   (list "pretty-ms" "9.3.1"
         "0ns7yk4my8c6dqpcgr9bnqv10mq1dc23p1dk8klz0pl6x3s3q1n0"
         "node_modules/pretty-ms")
   (list "protobufjs" "7.6.6"
         "1zkdxclaj4cnznfahypp12qzykgi0zqyx9kd74kmsl3b0jrl20nz"
         "node_modules/protobufjs")
   (list "proxy-agent-negotiate" "1.1.0"
         "15qrra5km7sjly0mjs8q6r32w19sdn3ij779mzzv1a41sgaj7v3f"
         "node_modules/proxy-agent-negotiate")
   (list "quick-lru" "5.1.1"
         "1prmggnyx8kw2f4fxbqpaj9hnlpkxaydmkgrvi7qv8h9la25i0xr"
         "node_modules/quick-lru")
   (list "range-parser" "1.3.0"
         "1bhgiw8k39icavl8qkyzj6q8pbrkwzlmc0k86aqqhryvfb09xdsi"
         "node_modules/range-parser")
   (list "readdirp" "5.1.1"
         "19fm2ijz7kd44ifq0v9cbfkrkgka5ma5cjjf316a2pkijy0nhnlk"
         "node_modules/readdirp")
   (list "require-from-string" "2.0.2"
         "10ldp2bzb86czf47kmvirn9x2976yh6g0my7l1spg3whcm4llsfb"
         "node_modules/require-from-string")
   (list "resolve-alpn" "1.2.1"
         "0853fjjwl8as4px6mh6fcs59mnk4l5f4g7yl7pig0m9s72w4z5zx"
         "node_modules/resolve-alpn")
   (list "resolve.exports" "2.0.4"
         "0qyp7yvj3lyj6jk1xddps5sw4kc4wzhjkd9p7m7lpz82k6pysbps"
         "node_modules/resolve.exports")
   (list "responselike" "4.0.2"
         "0lhcnmivmx02bah63n9mf1bw3qc8nrv3r2xc1vwnq96ds4cwribq"
         "node_modules/responselike")
   (list "restructure" "3.0.2"
         "0hab2da45dfvciakkmp0hc0mdpa2969dwsyj95k609lk5svrbhhi"
         "node_modules/restructure")
   (list "retry" "0.13.1"
         "1140kg3sia3i6fi3bzpypam1gysa7i3szdyci3l7am44br2dh8bm"
         "node_modules/retry")
   (list "rrule" "2.8.1"
         "02rhrir83p0fx7jd7m1cyvaqimcgniglvq8bjpfgwfg79n5vcgj1"
         "node_modules/rrule")
   (list "run-applescript" "7.1.0"
         "17ccrallz3df13sh6pdkpfcni3i3gharlzh236qxd85a2xqwx6nj"
         "node_modules/run-applescript")
   (list "safe-buffer" "5.2.1"
         "1s5kvjpwqsc682zcy71h9c6pxla21sysfwj270x6jjkca421h62x"
         "node_modules/safe-buffer")
   (list "saxes" "6.0.0"
         "1nwn5r953v568imgl8zz9bkr1ra67zkbilk5qdsx3jqwpvxm5pqw"
         "node_modules/saxes")
   (list "semver" "7.8.6"
         "1gvirlhhqd90i2jlj11zq5kibmjxnbi6xhf60c25s7lb9qr4qn66"
         "node_modules/semver")
   (list "send" "1.2.1"
         "0wn46l21fl21yf5abnx3yr6fr2kq4cxm7ggf5g5xs8yx2srly9gs"
         "node_modules/send")
   (list "debug" "4.4.3"
         "19z48fpic8jbb2833gh3bviylzp9512i2dsqhxd91s3fjjfarhc9"
         "node_modules/send/node_modules/debug")
   (list "ms" "2.1.3"
         "1ii24v83yrryzmj9p369qxmpr53337kkqbdaklpmbv9hwlanwqgn"
         "node_modules/send/node_modules/ms")
   (list "serve-static" "2.2.1"
         "0hszcbfcncifwgxk060jy1andx4b7pzjbvig40cfnwlknlmzgm1n"
         "node_modules/serve-static")
   (list "setprototypeof" "1.2.0"
         "1qnzx8bl8h1vga28pf59mjd52wvh1hf3ma18d4zpwmijlrpcqfy8"
         "node_modules/setprototypeof")
   (list "sharp" "0.35.5"
         "1b592hhdm5val7ywbn0ycp27jpfd4qcs794cjf1w7x88ngkbnsrv"
         "node_modules/sharp")
   (list "shebang-command" "2.0.0"
         "0vjmdpwcz23glkhlmxny8hc3x01zyr6hwf4qb3grq7m532ysbjws"
         "node_modules/shebang-command")
   (list "shebang-regex" "3.0.0"
         "13wmb23w5srjpn9xx1c85yk5jbc5z9ypg0iz33h6nv5jdnmapnzy"
         "node_modules/shebang-regex")
   (list "shell-quote" "1.12.0"
         "19lqg1014hxd9avw6yl521qsdarwm21f9qz8hbvmymm0i9f2knrw"
         "node_modules/shell-quote")
   (list "sherpa-onnx-linux-x64" "1.13.8"
         "0b1ir72i5nz2dl4102bcc509l8ick8z48dbsla68b9axhb6ina8k"
         "node_modules/sherpa-onnx-linux-x64")
   (list "sherpa-onnx-node" "1.13.8"
         "1wghl7krynpa1ggamwgy5gfx6gy3zsd9272wrblvcl6r325pnanv"
         "node_modules/sherpa-onnx-node")
   (list "signal-exit" "4.1.0"
         "15dpm2y84hd7ybqy89raj6xza56dfj92i1vkad0sdxpc26l5hfwx"
         "node_modules/signal-exit")
   (list "standardwebhooks" "1.4.2"
         "0n6076xjq4mlsblms2nw5jwia0yshdlc37c0b25kg1jaispyr6d8"
         "node_modules/standardwebhooks")
   (list "statuses" "2.0.2"
         "1q4zjhjprvhdjc32px6b4b0i3ffn1mbqygp7yilbb204f4j0m06a"
         "node_modules/statuses")
   (list "strip-final-newline" "4.0.0"
         "17lsqdpy1wgnxm2g5ln2a86zps09a6xadqxq56rqsmgl373zcjax"
         "node_modules/strip-final-newline")
   (list "tiny-inflate" "1.0.3"
         "0klgdanxyf1rl8gs1ckpw9z41aww4a0n8gh4mypgzr94jhrjp4vk"
         "node_modules/tiny-inflate")
   (list "toidentifier" "1.0.1"
         "021fp42m51qbqbqabwhxky8bkfkkwza65lqiz7d2gqwd91vwqvqq"
         "node_modules/toidentifier")
   (list "ts-algebra" "2.0.0"
         "0p669fivm6k85ip9n54rv6bh70lcalrv43l6jhp9bdqyv27rdhzl"
         "node_modules/ts-algebra")
   (list "tslib" "2.9.1"
         "02k782x297dqwiilc0vmgdcf5gwlmsvc2g24hsq63hqjnm3ax4l0"
         "node_modules/tslib")
   (list "turndown" "7.2.5"
         "02wfx6ciqaxhz25167j3788s928fi5qsqd2ph8jzv9h7dk9w34by"
         "node_modules/turndown")
   (list "type-fest" "4.41.0"
         "0cl98zyggxrvx5w8adbyr4wvg3l4fmzcqrgia8q1kjfxlvh6kqbx"
         "node_modules/type-fest")
   (list "undici" "8.11.2"
         "1mxqkgsn03a1aindmkv4sbkdgkxj64vq0d9ylk3n5cnz82agg6y6"
         "node_modules/undici")
   (list "undici-types" "8.9.0"
         "1ikq7qx4grfa4k5pg93snwd2lzlxh7mki2mc1sr2245zri8phn1s"
         "node_modules/undici-types")
   (list "unicode-properties" "1.4.1"
         "0qlrhjjjz4mjlhgbrr45hb9falnnyiw3fbppij9xdi0jqxw89ynz"
         "node_modules/unicode-properties")
   (list "unicode-trie" "2.0.0"
         "1dffvsb50qy1wpcc3zpakgrv3rk9ggpbai6m5g25w3ar5427bfbx"
         "node_modules/unicode-trie")
   (list "unicorn-magic" "0.3.0"
         "13lh0rv0k0bafp02x2krzk7vdj3qjd3ng0qrfd7z4kqlczlbpgz4"
         "node_modules/unicorn-magic")
   (list "vary" "1.1.2"
         "0wbf4kmfyzc23dc0vjcmymkd1ks50z5gvv23lkkkayipf438cy3k"
         "node_modules/vary")
   (list "web-streams-polyfill" "3.3.3"
         "0m5v1r411b7vlziw4bgk1vxc8mkxbnklsq20bk9ylqq2vk9kiq8y"
         "node_modules/web-streams-polyfill")
   (list "which" "2.0.2"
         "1p2fkm4lr36s85gdjxmyr6wh86dizf0iwmffxmarcxpbvmgxyfm1"
         "node_modules/which")
   (list "which-command" "0.1.0"
         "1p9navjy2y8w7bffpgkd4a7y7qphx6ykihqg84c5c0423hq3rkly"
         "node_modules/which-command")
   (list "ws" "8.21.3"
         "1hrd1jn7vgi9f82x60bzkymf3gzrvii1f95rnm8cx4ap43pm8d6z"
         "node_modules/ws")
   (list "wsl-utils" "1.0.1"
         "1gpjqq6k5410fys3n73gi85a5arv0wvrvwxgpycazq2viimac3yh"
         "node_modules/wsl-utils")
   (list "xmlchars" "2.2.0"
         "1a3daxxjcy0p0qbxcqp6d9z6h1czsab5xabanyavvr33i4lh1ydx"
         "node_modules/xmlchars")
   (list "yaml" "2.9.1"
         "1lz5kpawfrwc1sb196r3my21qnl06213f65mnw3s5f2rym6cbxjf"
         "node_modules/yaml")
   (list "yocto-queue" "1.2.2"
         "1bhbd2ncrbx8ijmpfpwil87lzykr3fiwf4pvrsr1dg6g7wav3rv9"
         "node_modules/yocto-queue")
   (list "yoctocolors" "2.2.0"
         "0p3zgy88305bnmpiq9d69z2nhcsn85s4yf293j5s9m5w15223cxb"
         "node_modules/yoctocolors")
   (list "zod" "4.6.7"
         "166n05r9d8qg3w8yn3jvpmn562r7pr8wjgvrdql70cnrprax3vw4"
         "node_modules/zod")
))

(define %dsh-node-bin-links
  ;; (link target), both relative to the package directory, as npm
  ;; creates them in each node_modules/.bin.
  (list
   (list "node_modules/.bin/acorn" "../acorn/bin/acorn")
   (list "node_modules/.bin/anthropic-ai-sdk" "../@anthropic-ai/sdk/bin/cli")
   (list "node_modules/.bin/cordis" "../@deepseek-ai/cordis/bin.js")
   (list "node_modules/.bin/dsoffice" "../@deepseek-ai/libreoffice-kit/lib/cli.js")
   (list "node_modules/.bin/is-docker" "../is-docker/cli.js")
   (list "node_modules/.bin/is-inside-container" "../is-inside-container/cli.js")
   (list "node_modules/.bin/js-yaml" "../js-yaml/bin/js-yaml.js")
   (list "node_modules/.bin/node-which" "../which/bin/node-which")
   (list "node_modules/.bin/pi-ai" "../@earendil-works/pi-ai/dist/cli.js")
   (list "node_modules/.bin/semver" "../semver/bin/semver.js")
   (list "node_modules/.bin/which-command" "../which-command/cli.js")
   (list "node_modules/.bin/yaml" "../yaml/bin.mjs")
))

;; What the dsh package hands to its build: one download derivation per
;; tarball, named after the path it belongs at, and the name/path pairs that
;; tell the build where to unpack each one.
(define %dsh-node-inputs
  (map (lambda (spec)
         (match spec
           ((name version digest path)
            (cons (dsh-input-name path)
                  (dsh-npm-origin name version digest)))))
       %dsh-node-modules))

(define %dsh-node-install-plan
  (map (lambda (spec)
         (match spec
           ((_ _ _ path) (cons (dsh-input-name path) path))))
       %dsh-node-modules))
