
{} (:schema-version |1)
  :modules $ {}
    |Quatrefoil-GL/quatrefoil $ {} (:commit |b015d41f70d832dc89d9fa9433eaecdfd68e3314)
      :ref-kind :tag
      :reference |0.3.26
      :repository |Quatrefoil-GL/quatrefoil
      :dependencies $ {} (|Triadica/touch-control |0.0.67)
        |calcit-lang/js-ffi |0.2.52
        |calcit-lang/quaternion |0.2.48
        |mvc-works/pointed-prompt |0.0.55
    |Respo/respo-markdown.calcit $ {} (:commit |b225b302fcb95ac54e725eaf241dc5b73996c15c)
      :ref-kind :tag
      :reference |0.9.27
      :repository |Respo/respo-markdown.calcit
      :dependencies $ {} (|Respo/respo-ui.calcit |0.16.24)
        |Respo/respo.calcit |0.20.21
        |calcit-lang/js-ffi |0.2.52
    |Respo/respo-router.calcit $ {} (:commit |ba4cff09e36cdff741d0212773ff2f58c688253a)
      :ref-kind :tag
      :reference |0.12.40
      :repository |Respo/respo-router.calcit
      :dependencies $ {} (|Respo/respo.calcit |0.20.24)
        |calcit-lang/js-ffi |0.2.54
    |Respo/respo-ui.calcit $ {} (:commit |9ea0af5da3f8dea8b966670681721a2157b18c59)
      :ref-kind :tag
      :reference |0.16.26
      :repository |Respo/respo-ui.calcit
      :dependencies $ {} (|Respo/respo-router.calcit |0.12.40)
        |Respo/respo.calcit |0.20.24
        |calcit-lang/js-ffi |0.2.54
    |Respo/respo.calcit $ {} (:commit |7a4ba2a815fae739e18231e95d570211ca31343f)
      :ref-kind :tag
      :reference |0.20.24
      :repository |Respo/respo.calcit
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.54
    |Triadica/touch-control $ {} (:commit |09af275bb2e578bd1fadbbddb4543b2445af6a9f)
      :ref-kind :tag
      :reference |0.0.67
      :repository |Triadica/touch-control
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.52
    |calcit-lang/js-ffi $ {} (:commit |1923a2f853579ddaeb87caa48cbf71a2c8406b3f)
      :ref-kind :tag
      :reference |0.2.55
      :repository |calcit-lang/js-ffi
      :dependencies $ {}
    |calcit-lang/quaternion $ {} (:commit |225ed225a5666f9efa4371d5e04a3163aba5fa59)
      :ref-kind :tag
      :reference |0.2.48
      :repository |calcit-lang/quaternion
      :dependencies $ {}
    |mvc-works/pointed-prompt $ {} (:commit |e8a09d8a80ea66ed27f96a0fa7026057b7443d8c)
      :ref-kind :tag
      :reference |0.0.55
      :repository |mvc-works/pointed-prompt
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.52
