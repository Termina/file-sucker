
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {}
    :default $ {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |respo-markdown.calcit/ |reel.calcit/ |skir/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
    :server $ {} (:description |) (:init-fn 'app.server/main!) (:mode :js) (:reload-fn 'app.server/reload!) (:target :node)
      :feature-policy $ {}
      :modules $ [] |skir/ |respo.calcit/ |respo-ui.calcit/
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'EventHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait EventHost (:target 'app.comp.container/InputTargetHost)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'FileArrayHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FileArrayHost
            .for-each! $ Fn app.comp.container/FileArrayHost
              Fn app.comp.container/FileHost Number app.comp.container/FileArrayHost $ -> Unit
              -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :for-each! |forEach
          :schema $ quote Trait
        'FileHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FileHost (:name 'String) (:size 'Number)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'FormDataHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FormDataHost
            .append! $ Fn app.comp.container/FormDataHost String app.comp.container/FileHost $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :append! |append
          :schema $ quote Trait
        'InputTargetHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait InputTargetHost
            :files $ JsNullish JsObject
            :value 'String
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :value
          :schema $ quote Trait
        'PromiseHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait PromiseHost
            .then! $ Fn app.comp.container/PromiseHost
              Fn JsObject $ -> Unit
              -> app.comp.container/PromiseHost
            .catch! $ Fn app.comp.container/PromiseHost
              Fn JsObject $ -> Unit
              -> app.comp.container/PromiseHost
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} (:catch! |catch) (:then! |then)
          :schema $ quote Trait
        'UploadProgressHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait UploadProgressHost (:loaded 'Number)
            :total $ JsNullish Number
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (reel on-control)
            let
                store $ :store reel
                location $ browser/location-host
              div
                {} $ :style $ .merge ui/global ui/column
                  {} (:padding |16px) (:font-size |16px)
                div
                  {} $ :style $ .merge ui/row
                    {} (:font-size |16px)
                      :color $ hsl 0 0 50
                      :font-weight |500
                  a
                    {} (:href |/files)
                      :style $ {} $ :font-family ui/font-fancy
                    <> "|Browse files"
                space-y 16
                div
                  {} $ :style $ .merge ui/center
                    {} (:padding |8px) (:position |relative)
                      :background-color $ hsl 240 80 70
                      :height |120px
                  <> "|Select files to upload" $ {} (:color |white) (:font-size |24px) (:font-family ui/font-fancy)
                  input $ {} (:type |file) (:multiple true) (:on-change on-file-selected!)
                    :style $ {} (:position |absolute) (:top |0px) (:bottom |0px) (:left |0px) (:right |0px) (:width |100%) (:opacity |0)
                space-y 16
                respo.core/keyed->
                  {} $ :style $ {}
                  -> (:logs store)
                    map-indexed $ fn (idx log)
                      respo.core/keyed-element idx $ div
                        {} $ :style $ {}
                          :color $ hsl 0 0 60
                          :font-family ui/font-fancy
                          :line-height |24px
                        <> log
                div
                  {} $ :style $ .merge ui/row
                    {} (:font-size |16px)
                      :color $ hsl 0 0 50
                      :font-weight |500
                  <> $ str "|Connected to "
                  space-x 8
                  a
                    {} $ :style $ {}
                      :color $ hsl 240 80 60
                      :font-family ui/font-fancy
                    <> $ .-host location
                if dev?
                  Some $ comp-controlled-reel (assoc reel :display? false)
                    {} $ :width |100%
                    , on-control
                  , None
          :examples $ []
          :schema $ quote $ Fn (reel.typed/State schema/Op schema/Store)
            Fn reel.typed/Control $ -> Unit
            -> respo.schema/Component
            :features :io :js-ffi :state
        'on-file-selected! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-file-selected! (e d!)
            let
                event $ js-cast (:event e) 'app.comp.container/EventHost
                target $ .-target event
                location $ browser/location-host
                files $ js-cast
                  match
                    js-nullish->option $ .-files target
                    (:some raw) (js/Array.from raw)
                    (:none) (calcit.js/js-array)
                  , 'app.comp.container/FileArrayHost
              calcit.js/set! (.-value target) |
              d! $ schema/Op :clear-logs
              files .for-each! $ fn (file i file-array)
                if
                  > (.-size file) (* 4 1024 1024 1024)
                  d! $ schema/Op :log "|File larger than 4G, which is not supported."
                  let
                      form $ js-cast (calcit.js/new js/FormData) 'app.comp.container/FormDataHost
                    form .append! |file file
                    d! $ schema/Op :log $ str "|sending " (.-name file)
                    let
                        promise $ js-cast
                            js-cast axios $ Fn JsObject $ -> JsObject
                            js-object
                              :url $ str (.-protocol location) |// (.-host location) |/upload
                              :data form
                              :method |post
                              :onUploadProgress $ fn (ratio)
                                fn-type $ Fn JsObject (-> Unit) (:features :io :js-ffi)
                                let
                                    progress $ js-cast ratio 'app.comp.container/UploadProgressHost
                                  d! $ schema/Op :log $ match
                                    js-nullish->option $ .-total progress
                                    (:some total)
                                      if (> total 0)
                                        str "|Uploading " $ format-percent (.-loaded progress) total
                                        str "|Uploading " (.-loaded progress) "| bytes"
                                    (:none)
                                      str "|Uploading " (.-loaded progress) "| bytes"
                          , 'app.comp.container/PromiseHost
                      let
                          handled $ promise .then! $ fn (response)
                            d! $ schema/Op :log $ str (.-name file) "| uploaded!"
                        handled .catch! $ fn (error) (eprintln error)
                          d! $ schema/Op :log $ str error
                , &unit
            , &unit
          :examples $ []
          :schema $ quote $ Fn respo.schema/RespoEvent
            Fn schema/Op $ -> Unit
            -> Unit
            :features :io :js-ffi
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            respo-ui.core :refer $ hsl
            respo-ui.core :as ui
            respo.core :refer $ defcomp <> div button textarea input span a
            respo.comp.space :refer $ space-x space-y
            respo-md.comp.md :refer $ comp-md
            app.config :refer $ dev?
            |axios :default axios
            app.util :refer $ format-percent
            reel.comp.reel :refer $ comp-controlled-reel
            js-ffi.browser :as browser
            app.schema :as schema
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |env $ .unwrap-or (get-env |mode) |release
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:storage |file-sucker) (:dev-ui |http://localhost:8100/main.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main.css) (:cdn-url |http://cdn.tiye.me/file-sucker/) (:title "|File Sucker") (:icon |http://cdn.tiye.me/logo/mvc-works.png)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *reel (typed/new-reel schema/store)
          :examples $ []
          :schema $ quote $ Ref (typed/State schema/Op schema/Store)
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            reset! *reel $ typed/record-op updater @*reel op (generate-id!)
              :timestamp $ shared/date-now-snapshot
            render-app!
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            when config/dev? $ calcit.js/load-console-formatter!
            render-app!
            listen-devtools! |k $ fn (op) (on-control! op)
            browser/set-before-unload! $ fn (e) (persist-storage!)
            browser/set-interval!
              fn () $ persist-storage!
              , 60000
            println "|App started."
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn mount-target ()
            .unwrap $ dom/query-selector |.app
          :examples $ []
          :schema $ quote $ Fn (-> respo.dom/DomElement) (:features :js-ffi)
        'on-control! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-control! (control)
            reset! *reel $ typed/apply-control updater @*reel control
            render-app!
          :examples $ []
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :state)
        'persist-storage! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn persist-storage! ()
            browser/storage-set!
              .unwrap-or (get config/site :storage) |file-sucker
              format-cirru-edn $ :store @*reel
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ typed/refresh updater @*reel schema/store
                render-app!
                (js-cast hud! (Fn String String (-> Unit)))
                  , |ok~ |Ok
              (js-cast hud! (Fn String JsObject (-> Unit)))
                , |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render! (mount-target)
              comp-container @*reel $ fn (op) (on-control! op)
              fn (op) (dispatch! op)
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            respo.core :refer $ render! clear-cache!
            app.comp.container :refer $ comp-container
            app.updater :refer $ updater
            app.schema :as schema
            reel.util :refer $ listen-devtools!
            app.config :as config
            |./calcit.build-errors :default build-errors
            |bottom-tip :default hud!
            reel.typed :as typed
            respo.ffi.browser :as dom
            js-ffi.browser :as browser
            js-ffi.shared :as shared
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'FileInfo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct FileInfo (:name String) (:size Number) (:created-time Number)
          :examples $ []
          :schema $ quote StructDef
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) StateValue
            :log String
            :clear-logs
            :hydrate-storage Store
          :examples $ []
          :schema $ quote EnumDef
        'StateValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion StateValue Bool Number String Tag (List StateValue) (Map respo.schema/CoordKey StateValue)
          :examples $ []
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store
            :states $ Map respo.schema/CoordKey StateValue
            :logs $ List String
          :examples $ []
          :schema $ quote StructDef
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            Store :states ({}) :logs $ []
          :examples $ []
          :schema $ quote Store
          :tests $ [] $ %{} 'TestEntry (:name |operation-contracts)
            :code $ quote $ let
                logged $ app.updater/updater store (Op :log "|上传完成") |fixture 0
                cleared $ app.updater/updater logged (Op :clear-logs) |fixture 1
                updated $ app.updater/updater cleared
                  Op :states ([] :upload)
                    {} $ :progress 50
                  , |fixture 2
              assert= ([] "|上传完成") (:logs logged)
              assert= ([]) (:logs cleared)
              assert= (Some 50)
                match
                  .get (:states updated) :upload
                  (:some upload-sv)
                    match upload-sv
                      (Map upload-map)
                        match (.get upload-map :data)
                          (:some data-sv)
                            match data-sv
                              (Map data-map)
                                match (.get data-map :progress)
                                  (:some progress-sv)
                                    match progress-sv
                                      (Number n) (Some n)
                                      _ None
                                  _ None
                              _ None
                          _ None
                      _ None
                  _ None
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
    'app.server $ %{} 'FileEntry
      :defs $ {}
        'AddressArrayHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait AddressArrayHost
            .for-each! $ Fn app.server/AddressArrayHost
              Fn String Number app.server/AddressArrayHost $ -> Unit
              -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} $ :for-each! |forEach
          :schema $ quote Trait
        'ChalkHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait ChalkHost
            .yellow! $ Fn app.server/ChalkHost String $ -> String
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} $ :yellow! |yellow
          :schema $ quote Trait
        'DayjsHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait DayjsHost
            .format! $ Fn app.server/DayjsHost String $ -> String
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} $ :format! |format
          :schema $ quote Trait
        'FileIndexItem $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion FileIndexItem String respo.schema/Element
          :examples $ []
          :schema $ quote UnionDef
        'FileIndexPromiseHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FileIndexPromiseHost
            .then! $ Fn app.server/FileIndexPromiseHost
              Fn (Map Tag HttpResponseField) (-> Unit)
              -> app.server/FileIndexPromiseHost
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} $ :then! |then
          :schema $ quote Trait
        'FilesHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FilesHost
            :file $ JsNullish app.server/UploadedFilesHost
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
          :schema $ quote Trait
        'FsStatHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FsStatHost (:size 'Number) (:ctime-ms 'Number)
            .is-file? $ Fn app.server/FsStatHost $ -> Bool
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} (:ctime-ms |ctimeMs) (:is-file? |isFile)
          :schema $ quote Trait
        'HeadersHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait HeadersHost
            :origin $ JsNullish String
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
          :schema $ quote Trait
        'HttpResponse $ %{} 'CodeEntry
          :doc "|An immediate HTTP response or a deferred handler."
          :code $ quote $ defunion HttpResponse (Map Tag HttpResponseField)
            Fn
              Fn (Map Tag HttpResponseField) (-> Unit)
              -> Unit
              :features :js-ffi :io
          :examples $ []
          :schema $ quote UnionDef
        'HttpResponseField $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion HttpResponseField Number String (Map String String)
          :examples $ []
          :schema $ quote UnionDef
        'IncomingFormHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait IncomingFormHost
            .parse! $ Fn app.server/IncomingFormHost app.server/RequestHost
              Fn (JsNullish JsObject) JsObject app.server/FilesHost $ -> Unit
              -> JsObject
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} $ :parse! |parse
          :schema $ quote Trait
        'PackageHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait PackageHost (:name 'String) (:version 'String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
          :schema $ quote Trait
        'ProcessEnvHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait ProcessEnvHost (:pwd 'String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} $ :pwd |PWD
          :schema $ quote Trait
        'QrcodeHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait QrcodeHost
            .generate! $ Fn app.server/QrcodeHost String JsObject
              Fn String $ -> Unit
              -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} $ :generate! |generate
          :schema $ quote Trait
        'RequestHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait RequestHost (:headers 'app.server/HeadersHost) (:method 'String) (:url 'String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :writable $ #{} :url
          :schema $ quote Trait
        'RouteResult $ %{} 'CodeEntry
          :doc "|An immediate response, deferred response, or completed Node response effect."
          :code $ quote $ defunion RouteResult HttpResponse Tag
          :examples $ []
          :schema $ quote UnionDef
        'StatsArrayHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait StatsArrayHost
            .at $ Fn app.server/StatsArrayHost Number $ -> app.server/FsStatHost
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
          :schema $ quote Trait
        'TaskArrayHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait TaskArrayHost
            .push! $ Fn app.server/TaskArrayHost JsObject $ -> Number
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} $ :push! |push
          :schema $ quote Trait
        'UploadedFileHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait UploadedFileHost
            :original-filename $ JsNullish String
            :filepath 'String
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
          :schema $ quote Trait
        'UploadedFilesHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait UploadedFilesHost
            .at $ Fn app.server/UploadedFilesHost Number $ -> (JsNullish app.server/UploadedFileHost)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
          :schema $ quote Trait
        'UrlModuleHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait UrlModuleHost
            .file-url-to-path! $ Fn app.server/UrlModuleHost JsObject $ -> String
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} $ :file-url-to-path! |fileURLToPath
          :schema $ quote Trait
        'check-version! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn check-version! ()
            fn-type $ Fn (-> Unit) (:features :js-ffi) (:async)
            let
                pkg $ read-package-info
                version $ .-version pkg
                npm-version $ let
                    version $ calcit.js/js-await $
                      js-cast latest-version $ Fn String $ -> JsObject
                      .-name pkg
                  match (try-decode-map-as version String)
                    (:ok text) text
                    (:err _) (raise "|Registry version must be a String")
              if (= npm-version version) (println "|Running latest version" version)
                println $ yellow-text $ str "|New version " npm-version "| available, current one is " version "| . Please upgrade!" "|\n\nyarn global add file-sucker\n"
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi) (:async)
        'dirname $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dirname ()
            let
                url-module $ js-cast url app.server/UrlModuleHost
              node/path-dirname $ url-module .file-url-to-path! $ calcit.js/new js/URL | js/import.meta.url
          :examples $ []
          :schema $ quote $ Fn (-> String) (:features :js-ffi)
        'first-uploaded-file $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn first-uploaded-file (files)
            match
              js-nullish->option $ .-file files
              (:none) None
              (:some items)
                js-nullish->option $ items .at 0
          :examples $ []
          :schema $ quote $ Fn FilesHost
            -> $ Option UploadedFileHost
            :features :js-ffi
        'format-created-time $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn format-created-time (timestamp)
            let
                value $ js-cast
                    js-cast dayjs $ Fn Number $ -> JsObject
                    , timestamp
                  , app.server/DayjsHost
              value .format! "|MM-DD HH:mm"
          :examples $ []
          :schema $ quote $ Fn Number (-> String) (:features :js-ffi)
        'is-file-path? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn is-file-path? (filename)
            let
                stat $ js-cast (fs/lstatSync filename) app.server/FsStatHost
              stat .is-file?
          :examples $ []
          :schema $ quote $ Fn String (-> Bool) (:features :js-ffi)
        'load-stats! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn load-stats! (xs)
            fn-type $ Fn (List String)
              -> $ List app.schema/FileInfo
              :features :js-ffi
              :async
            let
                tasks $ make-task-array
              &doseq (name xs)
                tasks .push! $ fs-promises/stat name
              let
                  stats $ js-cast
                    calcit.js/js-await $ js/Promise.all tasks
                    , app.server/StatsArrayHost
                map-indexed xs $ fn (idx name)
                  let
                      stat $ .at stats idx
                    app.schema/FileInfo :name name :size (.-size stat) :created-time $ .-ctime-ms stat
          :examples $ []
          :schema $ quote $ Fn (List String)
            -> $ List app.schema/FileInfo
            :features :js-ffi
            :async
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            let
                port $ decode-map-as
                  js/parseInt $ node/env-or |PORT $ node/env-or |port |4000
                  , 'Number
                host $ node/env-or |HOST |0.0.0.0
                address-list $ js-cast
                  if (= host |0.0.0.0) addresses $ calcit.js/js-array host
                  , 'app.server/AddressArrayHost
                qrcode-client $ js-cast qrcode 'app.server/QrcodeHost
              skir/create-server! on-request! $ Some $ {} (:port port) (:host host)
                :after-start $ fn (_options)
                  address-list .for-each! $ fn (ip-address _idx _array)
                    let
                        address $ str |http:// ip-address |: port
                      println "|Open page on your phone and send file:" &newline address
                      qrcode-client .generate! address
                        js-object $ :small true
                        fn (text) (println text) &unit
                      , &unit
                  match (node/env-get |NO_VERSION_CHECK)
                    (:none) (check-version!)
                    (:some value)
                      if (= value |false) (check-version!) (println "|[INFO] skipped version checking.")
                  , &unit
              , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'make-task-array $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn make-task-array ()
            js-cast (calcit.js/js-array) app.server/TaskArrayHost
          :examples $ []
          :schema $ quote $ Fn (-> TaskArrayHost) (:features :js-ffi)
        'new-upload-form $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn new-upload-form (size-limit)
            formidable $ js-object (:maxFieldsSize size-limit) (:maxFileSize size-limit) (:maxTotalFileSize size-limit) (:maxFiles 1)
          :examples $ []
          :ffi $ {} (:backend :js) (:target :node)
            :js $ {}
              :inline "|(sizeLimit) => formidable.default({ maxFieldsSize: sizeLimit, maxFileSize: sizeLimit, maxTotalFileSize: sizeLimit, maxFiles: 1 })"
              :modules $ {} $ :formidable |formidable
          :schema $ quote $ Fn Number (-> JsObject) (:features :js-ffi)
        'on-download! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-download! (req res)
            calcit.js/set! (.-url req)
              &str:replace (.-url req) |/files/ |/
            println |url $ .-url req
            serve-files! req res
            , :effect
          :examples $ []
          :schema $ quote $ Fn RequestHost node/NodeServerResponseHost (-> Tag) (:features :io :js-ffi)
        'on-file-indexed! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-file-indexed! (req res)
            fn-type $ Fn RequestHost node/NodeServerResponseHost
              -> $ Map Tag HttpResponseField
              :features :io :js-ffi
              :async
            let
                filenames $ filter (read-file-names) is-file-path?
                file-list $ calcit.js/js-await $ load-stats! filenames
                sorted-files $ sort file-list $ fn (a b) (&compare b.:created-time a.:created-time)
                result $ make-string $ html ({})
                  head ({})
                    create-element :meta $ {}
                      :content "|width=device-width, initial-scale=1, maximum-scale=1.0, user-scalable=no"
                      :name |viewport
                    create-element :meta $ {} $ :charset |utf8
                    link $ {} (:rel |stylesheet)
                      :href |http://cdn.tiye.me/favored-fonts/josefin-sans.css
                  body ({})
                    div ({})
                      if (empty? filenames)
                        Some $ div
                          {} $ :style $ .merge ui/center
                            {} $ :padding |80px
                          <> "|No files" $ {} (:font-family ui/font-fancy)
                            :color $ hsl 0 0 80
                            :font-size |40px
                            :font-weight |300
                        , None
                      respo.core/keyed->
                        {} $ :style $ {} (:padding "|24px 8px")
                        map sorted-files $ fn (file)
                          respo.core/keyed-element file.:name $ div
                            {} $ :style $ .merge ui/row
                              {} $ :line-height |40px
                            a $ {}
                              :href $ str |/files/ file.:name
                              :inner-text file.:name
                              :style $ {} (:text-decoration |none) (:font-family ui/font-fancy) (:font-size |16px) (:max-width |50vw) (:overflow |hidden) (:text-overflow |ellipsis)
                            space-x 16
                            <>
                                js-cast prettysize $ Fn Number $ -> String
                                , file.:size
                              {} (:font-family ui/font-fancy)
                                :color $ hsl 0 0 70
                                :font-size |12px
                            space-x 16
                            <> (format-created-time file.:created-time)
                              {} (:font-family ui/font-fancy)
                                :color $ hsl 0 0 70
                                :font-size |12px
              assert-type
                {} (:code 200)
                  :headers $ {} $ |Content-Type |text/html
                  :body result
                Map Tag HttpResponseField
          :examples $ []
          :schema $ quote $ Fn RequestHost node/NodeServerResponseHost
            -> $ Map Tag HttpResponseField
            :features :io :js-ffi
            :async
        'on-page! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-page! (req res) (serve req res) :effect
          :examples $ []
          :schema $ quote $ Fn RequestHost node/NodeServerResponseHost (-> Tag) (:features :js-ffi)
        'on-request! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-request! (req-edn res)
            match (:original-request req-edn)
              (:none)
                assert-type
                  {} (:code 500) (:body "|Missing original Node request")
                  Map Tag HttpResponseField
              (:some original)
                let
                    req $ js-cast original 'app.server/RequestHost
                    req-url $ :url req-edn
                  cond
                      = |/upload req-url
                      on-upload! req res
                    (or (= req-url |/files) (= req-url |/files/))
                      fn (send!)
                        fn-type $ Fn
                          Fn (Map Tag HttpResponseField) (-> Unit)
                          -> Unit
                          :features :js-ffi :io
                        let
                            index-promise $ js-cast (on-file-indexed! req res) 'app.server/FileIndexPromiseHost
                          index-promise .then! send!
                          , &unit
                    (starts-with? req-url |/files/) (on-download! req res)
                    true $ on-page! req res
          :examples $ []
          :schema $ quote $ Fn skir.schema/Request node/NodeServerResponseHost (-> RouteResult) (:features :io :js-ffi)
        'on-upload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-upload! (req res)
            match
              js-nullish->option $ .-origin $ .-headers req
              (:some origin) (res .set-header |Access-Control-Allow-Origin origin)
              (:none) &unit
            res .set-header |Access-Control-Allow-Methods |POST,GET,OPTIONS
            match (.-method req)
              |POST $ fn (send!)
                fn-type $ Fn
                  Fn (Map Tag HttpResponseField) (-> Unit)
                  -> Unit
                  :features :js-ffi
                let
                    size-limit $ * 4 1024 1024 1024
                    form $ js-cast (new-upload-form size-limit) 'app.server/IncomingFormHost
                  println "|New request of file transferring..."
                  form .parse! req $ fn (error fields files)
                    if (js-nullish? error)
                      match (first-uploaded-file files)
                        (:none)
                          send! $ {} (:code 400) (:body "|Missing file")
                        (:some file)
                          match
                            js-nullish->option $ .-original-filename file
                            (:none)
                              send! $ {} (:code 400) (:body "|Missing filename")
                            (:some original-name)
                              let
                                  filename $ node/path-basename original-name
                                  filepath $ .-filepath file
                                if
                                  or (empty? filename) (= filename |.) (= filename |..)
                                  send! $ {} (:code 400) (:body "|Invalid filename")
                                  do (println "|Received file:" filename)
                                    fs/rename filepath
                                      node/path-join (node/cwd) filename
                                      fn (rename-error)
                                        fn-type $ Fn (JsNullish JsObject) (-> Unit) (:features :js-ffi)
                                        if (js-nullish? rename-error)
                                          send! $ {} (:code 200)
                                            :headers $ {}
                                            :message |Uploaded
                                          send! $ {} (:code 500) (:body "|Could not save uploaded file")
                                        , &unit
                      send! $ {} (:code 400) (:body "|Invalid upload")
                    , &unit
                  , &unit
              |GET $ {} (:code 200) (:body "|use POST")
              |OPTIONS $ {} (:code 200) (:body |ok)
              _ $ {} (:code 404) (:body "|method not supported")
          :examples $ []
          :schema $ quote $ Fn RequestHost node/NodeServerResponseHost (-> HttpResponse) (:features :io :js-ffi)
        'read-file-names $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn read-file-names () (node/read-dir! |.)
          :examples $ []
          :schema $ quote $ Fn
            -> $ List String
            :features :js-ffi
        'read-package-info $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn read-package-info ()
            js-cast
              js/JSON.parse $ node/read-text! $ node/path-join (dirname) |../package.json
              , 'app.server/PackageHost
          :examples $ []
          :schema $ quote $ Fn (-> PackageHost) (:features :js-ffi)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! () (println |reloaded!) &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi)
        'serve $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn serve (req res) (static/servePage req res) &unit
          :examples $ []
          :schema $ quote $ Fn RequestHost node/NodeServerResponseHost (-> Unit) (:features :js-ffi)
        'serve-files! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn serve-files! (req res) (static/serveFiles req res) &unit
          :examples $ []
          :schema $ quote $ Fn RequestHost node/NodeServerResponseHost (-> Unit) (:features :js-ffi)
        'yellow-text $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn yellow-text (text)
            let
                chalk-client $ js-cast chalk app.server/ChalkHost
              chalk-client .yellow! text
          :examples $ []
          :schema $ quote $ Fn String (-> String) (:features :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.server
          :require (|formidable :default formidable) (|fs :as fs) (|qrcode-terminal :default qrcode) (|dayjs :default dayjs) (|prettysize :default prettysize) (|latest-version :default latest-version) (|chalk :default chalk)
            respo.render.html :refer $ make-string
            respo.core :refer $ div html head body <> span a style link create-element
            respo.comp.space :refer $ comp-space
            respo-ui.core :as ui
            respo-ui.core :refer $ hsl
            skir.core :as skir
            respo.comp.space :refer $ space-x space-y
            |../entry/address.mjs :refer $ addresses
            |url :default url
            js-ffi.node :as node
            |../entry/static.mjs :as static
            |node:fs/promises :as fs-promises
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor s)
                assoc store :states $ decode-map-as
                  respo.cursor/update-state-tree (:states store) cursor s
                  Map respo.schema/CoordKey app.schema/StateValue
              (:hydrate-storage data) data
              (:log data)
                assoc store :logs $ prepend (:logs store) data
              (:clear-logs)
                assoc store :logs $ []
          :examples $ []
          :schema $ quote $ Fn app.schema/Store app.schema/Op String Number (-> app.schema/Store)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
          :require $ respo.cursor :refer $ update-states
    'app.util $ %{} 'FileEntry
      :defs $ {} $ 'format-percent
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn format-percent (part total)
            str
              .!toFixed
                * 100 $ / part total
                , 1
              , |%
          :examples $ []
          :schema $ quote $ Fn Number Number (-> String) (:features :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.util
