
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |touch-control/ |pointed-prompt/ |quatrefoil/ |respo.calcit/ |respo-ui.calcit/ |respo-markdown.calcit/ |quaternion/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'app.updater/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'MaterialValue $ %{} 'CodeEntry
          :doc "|本示例材质值域为 Tag、Number、Bool，不代表库的全部材质 API。style-point 的 JS 材质合同额外使用 JsNullish 保留原未指定颜色时写入 nil 的语义。"
          :code $ quote $ defunion MaterialValue Tag Number Bool
          :examples $ []
          :schema $ quote UnionDef
        'Projection $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Projection (:p0 quaternion.vector/V3) (:scale Number) (:shadow quaternion.vector/V3) (:x Number) (:y Number)
          :examples $ []
          :schema $ quote StructDef
        'calc-unit-x-axis $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calc-unit-x-axis (p)
            match p $
              :v3 a b c
              v-scale
                v3 (negate c) 0 a
                / 1 $ sqrt $ sum-squares a c
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 (-> quaternion.vector/V3)
          :tests $ [] $ %{} 'TestEntry (:name |perpendicular-screen-axes)
            :code $ quote $ do
              assert= (v3 0 0 1)
                calc-unit-x-axis $ v3 1 0 0
              assert= (v3 0 1 0)
                calc-unit-y-axis $ v3 1 0 0
              assert= 25 $ sum-squares 3 4
        'calc-unit-y-axis $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calc-unit-y-axis (p)
            match p $
              :v3 a b c
              v-scale
                v3 (* -1 a b) (sum-squares a c) (* -1 b c)
                / 1 $ sqrt $ sum-squares (* a b) (sum-squares a c)
                  Some $ * b c
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 (-> quaternion.vector/V3)
        'comp-axis $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-axis ()
            line-segments $ {}
              :segments $ []
                [] ([] -100 0 0) ([] 100 0 0)
                [] ([] 0 -100 0) ([] 0 100 0)
                [] ([] 0 0 -100) ([] 0 0 100)
              :material style-line
          :examples $ []
          :schema $ quote $ Fn (-> quatrefoil.schema/Shape)
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container ()
            let
                look-distance $ v3 20 30 -60
                s 0.5
                targets $ [] $ v3 80 70 -50
                projections $ map targets $ fn (p)
                  fn-type $ Fn quaternion.vector/V3 $ -> Projection
                  transform-3d p look-distance s
                scaled 0.006
              scene ({})
                group
                  {}
                    :scale $ v3 scaled scaled scaled
                    :position $ v3 0 0.9 -0.2
                  ambient-light $ {} $ :color 0x666666
                  comp-axis
                  comp-mark-point |C (Some 0xffffff) look-distance
                  mesh-line $ {}
                    :points $ map
                      [] (v-scale look-distance 5)
                        v-scale look-distance $ negate s
                      , v3-list
                    :material $ assoc style-bold-line :color 0x44aa44
                  group ({}) & $ map-indexed projections $ fn (idx pro)
                    fn-type $ Fn Number Projection $ -> quatrefoil.schema/Shape
                    let
                        q-point $ v-scale look-distance $ :scale pro
                        distance-v $ v- (:p0 pro) q-point
                        next-axis $ v-scale (cross-unit distance-v look-distance) (v-length distance-v)
                      group ({})
                        comp-mark-point |P (Some 0xffffff) (:p0 pro)
                        mesh-line $ {}
                          :points $ map
                            [] (:p0 pro) q-point
                            , v3-list
                          :material $ assoc style-bold-line :color 0xccccff
                        comp-mark-point |Q None q-point
                        mesh-line $ {}
                          :points $ map
                            [] q-point $ v+ q-point next-axis
                            , v3-list
                          :material $ assoc style-bold-line :color 0xccccff
                        comp-mark-point |R (Some 0xaaaaff) (v+ q-point next-axis)
                        mesh-line $ {}
                          :points $ map (range 320)
                            fn (idx)
                              fn-type $ Fn Number $ -> (List Number)
                              v3-list $ v+ q-point
                                v-scale distance-v $ cos $ * idx 0.02
                                v-scale next-axis $ sin $ * idx 0.02
                          :material $ assoc style-bold-line :color 0xff5533
                  comp-mark-point |O None $ v3 0 0 0
                  point-light $ {} (:color 0xffffff) (:intensity 1.4) (:distance 200)
                    :position $ v3 20 40 50
          :examples $ []
          :schema $ quote $ Fn (-> quatrefoil.schema/Component)
        'comp-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-demo ()
            group ({})
              box $ {} (:width 16) (:height 4) (:depth 6)
                :position $ [] -40 0 0
                :material $ {} (:kind :mesh-lambert) (:color 0x808080) (:opacity 0.6)
                :event $ {} $ :click
                  quatrefoil.schema/EventHandler :click $ fn (e d!) (d! :demo false)
              sphere $ {} (:radius 8)
                :position $ [] 10 0 0
                :material $ {} (:kind :mesh-lambert) (:opacity 0.6) (:color 0x9050c0)
                :event $ {} $ :click
                  quatrefoil.schema/EventHandler :click $ fn (e d!) (d! :canvas false)
              group ({})
                text $ {} (:text |Quatrefoil) (:size 4) (:height 2)
                  :position $ [] -30 0 20
                  :material $ {} (:kind :mesh-lambert) (:color 0xffcccc)
              sphere $ {} (:radius 4) (:emissive 0xffffff) (:metalness 0.8) (:color 0x00ff00) (:emissiveIntensity 1) (:roughness 0)
                :position $ [] -10 20 0
                :material $ {} (:kind :mesh-basic) (:color 0xffff55) (:opacity 0.8) (:transparent true)
                :event $ {} $ :click
                  quatrefoil.schema/EventHandler :click $ fn (e d!) (d! :canvas false)
              point-light $ {} (:color 0xffff55) (:intensity 2) (:distance 200)
                :position $ [] -10 20 0
          :examples $ []
          :schema $ quote $ Fn (-> quatrefoil.schema/Component) (:features :io :state)
        'comp-grid $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-grid (look-distance screen-x screen-y)
            let
                gap 20
              group ({})
                line-segments $ {} (:position look-distance)
                  :segments $ concat
                    map (range -5 6)
                      fn (i)
                        fn-type $ Fn Number $ ->
                          List $ List Number
                        map
                          []
                            v+
                              v-scale screen-x $ * 5 gap
                              v-scale screen-y $ * 20 i
                            v+
                              v-scale screen-x $ * -5 gap
                              v-scale screen-y $ * 20 i
                          , v3-list
                    map (range -5 6)
                      fn (i)
                        fn-type $ Fn Number $ ->
                          List $ List Number
                        map
                          []
                            v+
                              v-scale screen-y $ * 5 gap
                              v-scale screen-x $ * 20 i
                            v+
                              v-scale screen-y $ * -5 gap
                              v-scale screen-x $ * 20 i
                          , v3-list
                  :material $ {} (:kind :line-basic) (:color 0x6677aa) (:opacity 0.4) (:transparent true)
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 quaternion.vector/V3 (-> quatrefoil.schema/Shape)
        'comp-mark-point $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-mark-point (label color position)
            let
                material $ match color
                  (:some value) (assoc style-point :color value)
                  (:none) (dissoc style-point :color)
              group
                {} $ :position position
                sphere $ {} (:radius 1) (:material material)
                text $ {} (:material material) (:size 6.0) (:depth 0.5) (:text label)
                  :position $ v3 2 0 1
          :examples $ []
          :schema $ quote $ Fn String (Option Number) quaternion.vector/V3 (-> quatrefoil.schema/Shape)
        'point-label $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn point-label (t idx)
            if (> idx 0) (str t "| " idx) t
          :examples $ []
          :schema $ quote $ Fn String Number (-> String)
        'square $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn square (x) (pow x 2)
          :examples $ []
          :schema $ quote $ Fn Number (-> Number)
        'style-bold-line $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-bold-line
            {} (:kind :mesh-line) (:color 0xaaaaff) (:transparent true) (:opacity 0.9) (:depthTest true) (:lineWidth 0.02)
          :examples $ []
          :schema $ quote $ Map Tag MaterialValue
        'style-line $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-line
            {} (:kind :line-basic) (:color 0x5555aa) (:opacity 0.9) (:transparent true)
          :examples $ []
          :schema $ quote $ Map Tag MaterialValue
        'style-point $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-point
            {} (:kind :mesh-lambert) (:color 0x808080) (:opacity 0.9)
          :examples $ []
          :schema $ quote $ Map Tag quatrefoil.schema/PropValue
        'sum-squares $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn sum-squares (a b c)
            + (square a) (square b)
              match c
                (:some v) (square v)
                (:none) 0
          :examples $ []
          :schema $ quote $ Fn Number Number (Option Number) (-> Number)
        'transform-3d $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn transform-3d (point look-distance s)
            match point $
              :v3 x y z
              match look-distance $
                :v3 a b c
                let
                    r $ /
                      + (* a x) (* b y) (* c z)
                      + (square a) (square b) (square c)
                    q $ / (+ s 1) (+ r s)
                    L1 $ sqrt $ + (* a a b b)
                      square $ sum-squares a c
                      * b b c c
                    y' $ *
                      /
                        + (* q y) (* b q s) (* -1 b s) (* -1 b)
                        sum-squares a c
                      , L1
                    x' $ *
                      /
                        -
                          + (* q x) (* a q s) (* -1 s a) (* -1 a)
                          * y' $ / (* -1 a b) L1
                        , c -1
                      sqrt $ sum-squares a c
                    z' $ negate r
                  Projection :p0 point :scale r :shadow (v3 x' y' z') :x x' :y y'
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 Number (-> Projection)
          :tests $ [] $ %{} 'TestEntry (:name |projection-contract)
            :code $ quote $ let
                projection $ transform-3d (v3 4 0 -2) (v3 0 0 -2) 0.5
              assert= (v3 4 0 -2) (:p0 projection)
              assert= 1 $ :scale projection
              assert= (v3 4 0 -1) (:shadow projection)
              assert= 4 $ :x projection
              assert= 0 $ :y projection
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            quatrefoil.alias :refer $ group box sphere point-light ambient-light perspective-camera scene text line line-segments mesh-line
            quatrefoil.core :refer $ defcomp >>
            app.math :refer $ v-length cross-unit v3-list
            quaternion.vector :refer $ v-scale v+ v- v3
    'app.comp.nav $ %{} 'FileEntry
      :defs $ {}
        'comp-nav $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-nav (menu?)
            respo.core/list->
              {} $ :class-name $ str css/global "| " css-nav
              concat
                [] $ [] 0 $ a
                  {} (:inner-text |Menu) (:class-name css/link)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      d! $ Op :toggle-menu
                if menu?
                  [] $ [] 1 $ div
                    {} $ :class-name css-pop-menu
                    space-y 24
                    comp-md-block (load-content |explain.md) ({})
                    space-y 120
                  []
          :examples $ []
          :schema $ quote $ Fn Bool (-> respo.schema/Component) (:features :state)
        'css-nav $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-nav
            {} $ |$0 $ {} (:color :white) (:position :absolute) (:top 0) (:left 0)
          :examples $ []
          :schema $ quote String
        'css-pop-menu $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-pop-menu
            {} $ |$0 $ {} (:max-height |90vh) (:border-radius |6px) (:padding "|8px 8px") (:z-index 900) (:position :fixed) (:left 8) (:top 32) (:overflow :auto)
              :color $ ui/hsl 0 0 30
              :background-color $ ui/hsl 0 0 100 $ Some 0.9
          :examples $ []
          :schema $ quote String
        'load-content $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro load-content (file)
            let
                p $ str |docs/ file
              quasiquote $ include-text ~p
          :examples $ []
          :schema $ quote $ Macro Syntax
            -> $ Expr String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.nav
          :require
            respo.core :refer $ defcomp div a
            respo.css :refer $ defstyle
            respo.comp.space :refer $ space-y
            respo-ui.css :as css
            respo-md.comp.md :refer $ comp-md-block
            app.updater :refer $ Op
            respo-ui.core :as ui
    'app.config $ %{} 'FileEntry
      :defs $ {} $ 'dev?
        %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :examples $ []
          :schema $ quote Bool
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *store false
          :examples $ []
          :schema $ quote $ Ref Bool
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            reset! *store $ updater @*store op
            render-app!
            , &unit
          :examples $ []
          :schema $ quote $ Fn app.updater/Op (-> Unit) (:features :io :js-ffi :state)
        'ignore-scene-event! $ %{} 'CodeEntry
          :doc "|The static scene has no operation dispatch. Navigation uses the separate typed Respo callback."
          :code $ quote $ defn ignore-scene-event! (_op _payload) &unit
          :examples $ []
          :schema $ quote $ Fn Op Payload (-> Unit) (:generics Op Payload)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            when dev? (calcit.js/load-console-formatter!) (println |Run-in-dev-mode)
            set-perspective-camera! $ {} (:fov 45)
              :aspect $ / (browser/viewport-width) (browser/viewport-height)
              :near 0.1
              :far 1000
              :position $ v3 0 1 2
            (js-cast inject_tree_methods (Fn (-> Unit)))
            let
                canvas-el $ js/document.querySelector |canvas
              if (js-present? canvas-el)
                init-renderer! canvas-el $ {} $ :background 0x110022
                raise |Missing-canvas-element
            render-app!
            calcit.js/set! js/window.onkeydown handle-key-event
            render-control!
            handle-control-events
            init-controls!
            println |App-started!
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn mount-target ()
            match (respo-dom/query-selector |.page)
              (:some element) element
              (:none) (raise |Missing-.page-mount-target)
          :examples $ []
          :schema $ quote $ Fn (-> respo.dom/DomElement) (:features :js-ffi)
        'on-store-change! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-store-change! (store previous) (render-app!)
          :examples $ []
          :schema $ quote $ Fn Bool Bool (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            let
                hud-fn $ js-cast hud! $ Fn String (JsNullish JsObject) (-> Unit)
              if (js-present? build-errors) (hud-fn |error build-errors)
                do (hud-fn |ok~ nil) (clear-cache!) (clear-control-loop!) (handle-control-events) (respo/clear-cache!) (render-app!) (calcit.js/set! js/window.onkeydown handle-key-event) (println |Code-updated.)
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render-canvas! (comp-container) ignore-scene-event!
            respo/render! (mount-target) (comp-nav @*store)
              fn (op)
                fn-type $ Fn app.updater/Op $ -> Unit
                dispatch! op
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            quatrefoil.core :refer $ render-canvas! init-controls! clear-cache! init-renderer! handle-key-event handle-control-events
            app.comp.container :refer $ comp-container
            app.updater :refer $ updater
            touch-control.core :refer $ render-control! clear-control-loop!
            |bottom-tip :default hud!
            |./calcit.build-errors :default build-errors
            app.config :refer $ dev?
            quatrefoil.dsl.object3d-dom :refer $ set-perspective-camera!
            respo.core :as respo
            app.comp.nav :refer $ comp-nav
            js-ffi.browser :as browser
            quaternion.vector :refer $ v3
            respo.ffi.browser :as respo-dom
            |@quatrefoil/utils :refer $ inject_tree_methods
    'app.math $ %{} 'FileEntry
      :defs $ {}
        'cross-unit $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn cross-unit (p1 p2)
            match p1 $
              :v3 a b c
              match p2 $
                :v3 x y z
                let
                    v $ v3
                      - (* b z) (* c y)
                      - (* c x) (* a z)
                      - (* a y) (* b x)
                    l $ v-length v
                  v-scale v $ / 1 l
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 quaternion.vector/V3 (-> quaternion.vector/V3)
          :tests $ [] $ %{} 'TestEntry (:name |axis-orientation)
            :code $ quote $ do
              assert= (v3 0 0 1)
                cross-unit (v3 1 0 0) (v3 0 1 0)
              assert= (v3 0 0 -1)
                cross-unit (v3 0 1 0) (v3 1 0 0)
        'v-length $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn v-length (v)
            match v $
              :v3 x y z
              sqrt $ + (* x x) (* y y) (* z z)
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 (-> Number)
          :tests $ [] $ %{} 'TestEntry (:name |vector-length)
            :code $ quote $ do
              assert= 5 $ v-length $ v3 3 4 0
              assert= 0 $ v-length $ v3 0 0 0
        'v3-list $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn v3-list (point)
            match point $
              :v3 x y z
              [] x y z
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3
            -> $ Tuple Number Number Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.math
          :require $ quaternion.vector :refer $ v-scale v3
    'app.updater $ %{} 'FileEntry
      :defs $ {}
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op (:toggle-menu)
          :examples $ []
          :schema $ quote EnumDef
        'updater $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (menu? op)
            match op $
              :toggle-menu
              not menu?
          :examples $ []
          :schema $ quote $ Fn Bool Op (-> Bool)
          :tests $ [] $ %{} 'TestEntry (:name |menu-toggle)
            :code $ quote $ do
              assert= true $ updater false $ Op :toggle-menu
              assert= false $ updater true $ Op :toggle-menu
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
