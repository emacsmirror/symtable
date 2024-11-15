;; -*- mode: lisp-data; lexical-binding: t -*-

;; hash table where:
;;   key = package
;; value = list of callables

(h* 'smart-bar      '(sb/this sb/that)
    'smart-foo      '(smart-foo-this
                      smart-foo-that
                      smart-foo--helper)
    'smart-foo-plus '(smart-foo-plus-these
                      smart-foo-plus--these)

    ;; The below are from actual packages

    'smart-forward  '(smart-forward
                      smart-backward
                      smart-down
                      smart-up)

    'llama '(## "llama" "llama--collect" "llama--maybe-face"
                "llama--match-and-fontify" "llama--fontify" "llama-fontify-mode"
                "llama--turn-on-fontify-mode" "global-llama-fontify-mode")

    'dash  '( "!cons" "!cdr" "--each" "-each" "--each-indexed" "-each-indexed"
              "--each-while" "-each-while" "--each-r" "-each-r" "--each-r-while"
              "-each-r-while" "--dotimes" "-dotimes" "-map" "--map"
              "--reduce-from" "--reduce" "-reduce" "--reduce-r-from"
              "-reduce-r-from" "-reduce-r" "--reductions-from"
              "-reductions-from" "-reductions" "--reductions-r-from"
              "-reductions-r-from" "-reductions-r" "--filter" "-filter"
              "-select" "--select" "-remove" "-reject" "--reject"
              "--remove-first" "-remove-first" "--reject-first" "--remove-last"
              "-remove-last" "--reject-last" "-remove-item" "--keep" "-keep"
              "-non-nil" "-map-indexed" "--map-when" "-map-when"
              "-replace-where" "-map-first" "--map-first" "-map-last"
              "--map-last" "-replace-first" "-replace-last" "--mapcat"
              "-mapcat" "--iterate" "-flatten" "-flatten-n" "-concat" "-copy"
              "--splice" "-splice" "--splice-list" "-cons*" "-snoc" "--first"
              "-first" "-find" "--some" "-some" "-any" "--any" "--every"
              "-every" "--last" "-last" "-second-item" "-third-item"
              "-fourth-item" "-fifth-item" "-last-item" "-butlast" "--count"
              "-count" "---truthy?" "-any?" "-some?" "--some?" "-any-p"
              "--any-p" "-some-p" "--some-p" "-all?" "-every?" "--every?"
              "-all-p" "--all-p" "-every-p" "--none?" "-none?" "-none-p"
              "--none-p" "--only-some?" "-only-some-p" "--only-some-p" "-slice"
              "--take-while" "--drop-while" "-drop-while" "-take" "-take-last"
              "-drop" "-split-at" "-rotate" "-insert-at" "-replace-at"
              "-update-at" "-remove-at" "-remove-at-indices" "--split-with"
              "-split-with" "--split-when" "-split-when" "--separate"
              "-separate" "-partition-all-in-steps" "-partition-all"
              "-partition" "--partition-by" "--partition-by-header"
              "-partition-by-header" "-partition-after-pred"
              "-partition-before-pred" "-partition-before-item" "--group-by"
              "-group-by" "-interleave" "--zip-with" "-zip-with" "-zip-lists"
              "-unzip-lists" "dash--length=" "dash--zip-lists-or-pair"
              "-zip-pair" "-zip-fill" "-unzip" "-cycle" "-pad" "--annotate"
              "dash--table-carry" "-table" "-table-flat" "--find-index"
              "-elem-index" "--find-indices" "-find-indices" "-elem-indices"
              "-find-last-index" "-select-by-indices" "-select-column" "->"
              "->>" "-->" "-as->" "-some->" "-some-->" "-doto" "--doto"
              "-grade-up" "-grade-down" "dash--match-ignore-place-p"
              "dash--match-cons-get-car" "dash--match-cons"
              "dash--get-expand-function" "dash--match-vector"
              "dash--match-vector-1" "dash--match-kv" "dash-expand:&hash"
              "dash-expand:&alist" "dash-expand:&hash?" "dash--match-kv-1"
              "dash--match-symbol" "dash--match" "-let*" "-let" "-lambda"
              "-setq" "-if-let*" "--if-let" "-when-let*" "-when-let"
              "--when-let" "dash--member-fn" "dash--hash-test-fn" "-distinct"
              "-uniq" "dash--size+" "-intersection" "-difference" "-powerset"
              "-frequencies" "dash--next-lex-perm" "dash--lex-perms"
              "dash--uniq-perms" "-permutations" "-inits" "-tails"
              "-common-prefix" "-contains?" "-contains-p" "-same-items?"
              "-same-items-p" "-is-suffix?" "-is-infix?" "-is-prefix-p"
              "-is-suffix-p" "-sort" "--sort" "-list" "-repeat" "-sum"
              "-running-sum" "-running-product" "-max" "-min" "-max-by"
              "-min-by" "--max-by" "-iota" "-fix" "--fix" "-unfold" "--unfold"
              "-cons-pair?" "-cons-to-list" "-value-to-list"
              "-tree-mapreduce-from" "-tree-mapreduce" "--tree-mapreduce"
              "-tree-map" "-tree-reduce-from" "--tree-reduce-from"
              "-tree-reduce" "-tree-map-nodes" "--tree-map-nodes" "-tree-seq"
              "-clone" "-partial" "-rpartial" "-juxt" "-compose" "-applify"
              "-flip" "-rotate-args" "-const" "-cut" "-not" "-orfn" "-andfn"
              "-counter" "-fixfn" "-prodfn" "dash-fontify-mode"
              "global-dash-fontify-mode" "dash-register-info-lookup")

    ;; (-union xht--callables-xht xht--helpers-xht)
    'xht  '( h-new h-empty-clone h-clr h-clr! h* h-s* h-t* h-st* h-reduce-r
   h--zip-vectors-with h-zip-vectors-with h-zip-vectors h--zip-lists-with
   h-zip-lists-with h-zip-lists h-let h-let-it h-htbl-form h-htbl-cm-str
   h-htbl-pp-str h-ht-form h-ht-cm-str h-ht-pp-str h-h*-form h-h*-cm-str
   h-h*-pp-str h-lambdify h-format h-vmap h--vmap h--vunzip-with h-vunzip-with
   h-vunzip h-vitems h-vkeys h-vvalues h-vrandom h-lmap h--lmap h-lkeep
   h--lkeep h--lunzip-with h-lunzip-with h-lunzip h-litems h-lkeys h-lvalues
   h-lrandom h-hmap h--hmap h-hmap! h--hmap! h-hmap* h--hmap* h-hmap*!
   h--hmap*! h-each h--each h-pop h-pop! h-pop-random h-pop-random! h-first
   h--first h-first! h--first! h-put! h-put h-put*! h-put* h-put-add!
   h-put-add h-put-add*! h-put-add* h-rem! h-rem h-rem*! h-rem* h-sel-keys
   h-sel-keys! h-sel h--sel h-sel! h--sel! h-sel* h--sel* h-sel*! h--sel*!
   h-rej-keys h-rej-keys! h-rej h--rej h-rej! h--rej! h-rej* h--rej* h-rej*!
   h--rej*! h-reverse h-reverse! h-reverse* h-reverse*! h-put-num-with*
   h-put-num-with*! h-put-inc* h-put-inc*! h-put-dec* h-put-dec*! h-has-key?
   h-has-key*? h-has-value? h-has-value*? h-has-pair? h-has-pair*? h-has-keys?
   h-has-values? h-has-pairs? h-mix! h-mix h-mix*! h-mix* h-dif! h-dif h-dif*!
   h-dif* h-cmn! h-cmn h-cmn*! h-cmn* h-kvl= h-pr== h-pr= h== h= h_= h~=
   h-props= h-alist= h-plist= h-json= h-lol= h-orgtbl= h-tsv= h-csv= h-ssv=
   h-type h-type= h-it= h-it~ h-clone* h<-ht h-2d<-1d h-1d<-2d h<-vector
   h->vector h<-list h->list h<-lines h->lines h<-kvl h->kvl h<-cons-pair
   h->cons-pair h<-alist h<-alist* h->alist h->alist* h<-plist h<-plist*
   h->plist h->plist* h<-json* h->json* h<-lol h->lol h<-orgtbl h->orgtbl
   h<-tsv h->tsv h<-ssv h->ssv h->csv h<-it h-kvl? h-alist? h-plist? h-lol?
   h-orgtbl? h-json? h-tsv? h-csv? h-ssv? h-prop h-props h-dim h-1d? h-2d?
   h-nested? h-it-dim h-it-empty? h-it-1d? h-it-2d? h-it-nested? h-write!
   h-write-ht-like! h-write-htbl-cm! h-write-htbl-pp! h-write-h*-cm!
   h-write-ht-cm! h-write-h*-pp! h-write-ht-pp! h-read h-read-ht-like
   h-read-htbl h-read-s h-read-tsv h-read-csv h-read-ssv h-read-json
   h-read-orgtbl h-read-lol h-read-alist h-read-plist h-read-list
   h-read-vector h-read-kvl h-read-lines h-read-cons-pair h-as-symbol
   h-as-string h-as-keyword h-as-number h-2d-new h-2d-header h-2d-idcol
   h-2d-id h-2d-row h-2d-col h-2d-hmap h--2d-hmap h-2d-hmap! h--2d-hmap!
   h-2d-sel-cols h-2d-sel-cols! h-2d-rej-cols h-2d-rej-cols! h-2d-transpose
   h-2d-transpose! h-as-set<-vector h-as-set<-list h-as-set<-lines
   h-as-set<-words h-count<-vector h-count<-list h-count<-lines h-count<-words
   h-count-put h-count-put! h? h-size h-copy h-get h-get* h-empty? h-has-key-p
   h-has-key*-p h-has-keys-p h-has-value-p h-has-value*-p h-has-values-p
   h-has-pair-p h-has-pair*-p h-has-pairs-p h-1d-p h-2d-p h-nested-p h-it-1d-p
   h-it-2d-p h-it-nested-p h-csv-p h-ssv-p h-tsv-p h-kvl-p h-lol-p h-json-p
   h-alist-p h-plist-p h-orgtbl-p h-p h-empty-p h-random h-unzip-with
   h--unzip-with h-unzip h-items h-keys h-values h-write-h*! h-write-ht!
   h-write-htbl! h-read-h h-2d-keys h-1d->2d h-2d->1d h<-csv xht-see-readme
   xht-see-function-in-readme xht-see-news xht-do-mode global-xht-do-mode
   xht-fontify-mode global-xht-fontify-mode xht-do xht-do-convert-dwim
   xht-do-h*-ify-dwim-to-clipboard xht-do-h*-ify-dwim-to-file
   xht-do-h*-ify-dwim-to-replace xht-do-h*-ify-dwim-to-new-buffer
   xht-do-h*-ify-dwim-to-point xht-do-h*-ify-selected-region-to-point
   xht-do-h*-ify-thing-at-point-to-point xht-do-h*-ify-last-sexp-to-point
   xht--init-size xht--init-size-exact xht--init-size-fixed
   xht--let-list-to-sexp xht--let-access-sexp xht--let-remove-dot
   xht--let-deep-dot-search xht--ht-like-format-type xht--put-add
   xht--reverse*! xht--number-with xht--number-with-1+ xht--number-with-1-
   xht--has-x*? xht--mix! xht--mix*! xht--dif! xht--dif*! xht--cmn! xht--cmn*!
   xht--equal? xht--props= xht---pr== xht---pr= xht--== xht--= xht--_= xht--~=
   xht--type= xht--it= xht--it~ xht--equal-many xht--thing-to-nat xht<--alist*
   xht-->alist* xht<--plist* xht-->plist* xht--list-to-orgtbl-row
   xht--list-to-tsv-row xht--2d-col-width xht--list-to-ssv-row xht<--*sv
   xht<--tsv xht<--csv xht<--ssv xht--*sv? xht--itify
   xht--ht-and-empty-or-2d+-or-error xht--count-put-ht! xht--count-put-vector!
   xht--count-put-list! xht--count-put-elem! xht--string->symbol
   xht--keyword->symbol xht--keyword->string xht--symbol->string
   xht--string->keyword xht--symbol->keyword xht--string->number
   xht--symbol->number xht--keyword->number xht--number->string
   xht--number->keyword xht--number->symbol xht--to-type xht--htstr-to-htbl
   xht--str-to-htbl xht--htbl-or-error xht--str-to-alist
   xht--canonicalize-alist xht--alist-or-error xht--str-to-plist
   xht--canonicalize-plist xht--plist-or-error xht--str-to-lol
   xht--canonicalize-lol xht--lol-or-error xht--dequote-list xht--str-to-list
   xht--list-or-error xht--cons-pair-or-error xht--str-to-vector
   xht--vector-or-error xht--str-nw? xht--quote xht--non-aggressively-insert
   xht--file-str-no-prop xht--buff-str-no-prop xht--remove-nested-nils
   xht--misc-examples xht--describe xht--display-org-subtree
   xht--goto-org-heading xht--goto-org-heading-pos xht--see-library-readme
   xht--locate-library-readme xht--libname->libfile xht--turn-on-do-mode
   xht--do-ht-opts-cleanup xht--do-input xht--do-convert-or-as-is
   xht--do-where-from xht--do-where-to xht--do-what-to-0D xht--do-what-to-1D-e
   xht--do-what-to-1D-i xht--do-what-to-2D xht--do-what-to-nested
   xht--do-format-to-ht-all xht--do-format-to-ht-write
   xht--do-format-to-non-ht-all xht--do-format-to-non-ht-write
   xht--do-make-final-string xht--do-read-from xht--do-read-file
   xht--do-read-clipboard xht--do-read-last-sexp xht--do-read-whole-buffer
   xht--do-read-selected-region xht--do-read-thing-at-point
   xht--do-type-of-thing-at-point xht--do-type-of-lstvec-at-point-maybe
   xht--do-as-string-orgtbl-at-point xht--do-as-string-string-at-point
   xht--do-as-string-lstvec-at-point xht--do-as-string-hshtbl-at-point
   xht--do-at-hash-table? xht--do-goto-hash-table-beginning-maybe
   xht--do-at-beginning-of-hash-table?
   xht--do-boundaries-of-hash-table-at-point xht--do-boundaries-of-last-sexp
   xht--do-boundaries-of-thing-at-point xht--do-boundaries-of-selected-region
   xht--do-json-format xht--do-json-cm-ify xht--do-json-pp-ify
   xht--do-string-cm-ify xht--do-string-escape xht--do-string-escape-ws
   xht--insert-str-from-here xht--non-aggressively-insert-str-from-here
   xht--if-with-spacing xht--to-display-buffer xht--form-last-sexp-eval
   xht--form-last-sexp xht--form-last-sexp-str
   xht--do-h*-ify-from-somewhere-to-somewhere xht--do-guess-where-from-option
   xht--fontlock-make-keywords xht--fontlock-rx-anaphoric-variables
   xht--fontlock-rx-exemplify-ert-macros xht--fontlock-make-rx
   xht--turn-on-fontify-mode))
