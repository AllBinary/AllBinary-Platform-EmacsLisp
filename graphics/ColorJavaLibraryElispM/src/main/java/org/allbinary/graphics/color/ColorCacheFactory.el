;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.color

(defclass ColorCacheFactory (JObject)
  ())

(defvar ColorCacheFactory.jclinit_state nil)
(defun ColorCacheFactory.jclinit ()
  (unless ColorCacheFactory.jclinit_state
    (setf ColorCacheFactory.jclinit_state t)
    (ColorCacheFactory.jinitializer))
  nil)

(defvar ColorCacheFactory.jcell_cacheInterface :jnone)
(defun ColorCacheFactory.jstatic_cacheInterface ()
  (ColorCacheFactory.jclinit)
  (when (eq ColorCacheFactory.jcell_cacheInterface :jnone) (setq ColorCacheFactory.jcell_cacheInterface nil) (setq ColorCacheFactory.jcell_cacheInterface nil))
  ColorCacheFactory.jcell_cacheInterface)
(defun ColorCacheFactory.jset_cacheInterface (value)
  (ColorCacheFactory.jclinit) (setq ColorCacheFactory.jcell_cacheInterface value))
(gv-define-simple-setter ColorCacheFactory.jstatic_cacheInterface ColorCacheFactory.jset_cacheInterface)

    
(defun ColorCacheFactory.jinitializer ()
  (let (l_logUtil l_commonStrings l_STATIC_BLOCK)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_STATIC_BLOCK "Static Block")
        (condition-case jcaught (progn
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_START) "ColorCacheFactory" l_STATIC_BLOCK)
            (setf (ColorCacheFactory.jstatic_cacheInterface) (AutomaticCacheInterfaceFactory.jm_getInstance_3 (ColorCacheableFactory.jnew_0) (slot-value (CacheTypeFactory.jm_getInstance_0) 'f_CACHE) (slot-value (CachePolicyFactory.jm_getInstance_0) 'f_THIRTY_MINUTES_TEN_THOUSAND_MAX)))
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_END) "ColorCacheFactory" l_STATIC_BLOCK)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) "ColorCacheFactory" l_STATIC_BLOCK l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun ColorCacheFactory.jnew_0 ()
  (ColorCacheFactory.jclinit)
  (let ((this (make-instance 'ColorCacheFactory)))
    (ColorCacheFactory.jinit_0 this)
    this))

(defun ColorCacheFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ColorCacheFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ColorCacheFactory.jstatic_cacheInterface)))))


(JR.classPackage "ColorCacheFactory" "org.allbinary.graphics.color")

