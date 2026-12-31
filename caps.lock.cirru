
{} (:schema-version |1)
  :modules $ {}
    |Respo/reel.calcit $ {} (:commit |755845e1e3adf5b23a0a58734ee2354f55b9314f)
      :ref-kind :tag
      :reference |0.12.0
      :repository |Respo/reel.calcit
      :dependencies $ {} (|Respo/respo.calcit |0.21.0)
        |calcit-lang/js-ffi |0.2.55
    |Respo/respo-markdown.calcit $ {} (:commit |9a5fdb8d92b31489aa9a3e38b8f1a41fcea1a452)
      :ref-kind :tag
      :reference |0.9.30
      :repository |Respo/respo-markdown.calcit
      :dependencies $ {} (|Respo/respo-ui.calcit |0.17.0)
        |Respo/respo.calcit |0.21.0
        |calcit-lang/js-ffi |0.2.55
    |Respo/respo-router.calcit $ {} (:commit |be5fc34346ea3db94aeabef4ae06d66d846cd811)
      :ref-kind :tag
      :reference |0.13.0
      :repository |Respo/respo-router.calcit
      :dependencies $ {} (|Respo/respo.calcit |0.22.0)
        |calcit-lang/js-ffi |0.2.59
    |Respo/respo-ui.calcit $ {} (:commit |c26cf2090314f22f426ed8f44868897e6939d34a)
      :ref-kind :tag
      :reference |0.19.0
      :repository |Respo/respo-ui.calcit
      :dependencies $ {} (|Respo/respo-router.calcit |0.13.0)
        |Respo/respo.calcit |0.22.1
        |calcit-lang/js-ffi |0.2.59
    |Respo/respo.calcit $ {} (:commit |3d02f5bdb922058f7ef54345ea6eabbe9d5f1634)
      :ref-kind :tag
      :reference |0.22.3
      :repository |Respo/respo.calcit
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.59
    |calcit-lang/js-ffi $ {} (:commit |b51b44bbd8c320181953c46af0f351b81ff14390)
      :ref-kind :tag
      :reference |0.2.59
      :repository |calcit-lang/js-ffi
      :dependencies $ {}
    |calcit-lang/skir $ {} (:commit |4465e78b064aaaadfe35ed28499e6162b352e38b)
      :ref-kind :tag
      :reference |0.0.62
      :repository |calcit-lang/skir
      :dependencies $ {} (|Respo/respo-router.calcit |0.13.0)
        |Respo/respo.calcit |0.22.3
        |calcit-lang/js-ffi |0.2.59
