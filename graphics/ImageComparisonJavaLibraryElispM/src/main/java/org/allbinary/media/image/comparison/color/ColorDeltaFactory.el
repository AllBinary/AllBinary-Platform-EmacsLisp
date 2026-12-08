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
;;;; package org.allbinary.media.image.comparison.color

(defclass ColorDeltaFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar ColorDeltaFactory.jclinit_state nil)
(defun ColorDeltaFactory.jclinit ()
  (unless ColorDeltaFactory.jclinit_state
    (setf ColorDeltaFactory.jclinit_state t)
    (ColorDeltaFactory.jinitializer))
  nil)

(defvar ColorDeltaFactory.jcell_cacheInterface :jnone)
(defun ColorDeltaFactory.jstatic_cacheInterface ()
  (ColorDeltaFactory.jclinit)
  (when (eq ColorDeltaFactory.jcell_cacheInterface :jnone) (setq ColorDeltaFactory.jcell_cacheInterface nil) (setq ColorDeltaFactory.jcell_cacheInterface nil))
  ColorDeltaFactory.jcell_cacheInterface)
(defun ColorDeltaFactory.jset_cacheInterface (value)
  (ColorDeltaFactory.jclinit) (setq ColorDeltaFactory.jcell_cacheInterface value))
(gv-define-simple-setter ColorDeltaFactory.jstatic_cacheInterface ColorDeltaFactory.jset_cacheInterface)

    
(defun ColorDeltaFactory.jinitializer ()
  (let (l_logUtil l_commonStrings l_STATIC_BLOCK l_instance)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_STATIC_BLOCK "Static Block")
        (setf l_instance "ColorDeltaFactory")
        (condition-case jcaught (progn
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_START) l_instance l_STATIC_BLOCK)
            (setf (ColorDeltaFactory.jstatic_cacheInterface) (CacheInterfaceFactory.jm_getInstance_2 (slot-value (CacheTypeFactory.jm_getInstance_0) 'f_CACHE) (slot-value (CachePolicyFactory.jm_getInstance_0) 'f_THIRTY_MINUTES_TEN_THOUSAND_MAX)))
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_END) l_instance l_STATIC_BLOCK)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) l_instance l_STATIC_BLOCK l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun ColorDeltaFactory.jnew_0 ()
  (ColorDeltaFactory.jclinit)
  (let ((this (make-instance 'ColorDeltaFactory)))
    (ColorDeltaFactory.jinit_0 this)
    this))

(defun ColorDeltaFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ColorDeltaFactory.jm_getInstance_2 (l_rgb1 l_rgb2)
  (let (l_colorDelta)
    (cl-block jreturn
        (setf l_colorDelta (jm_get_1 (ColorDeltaFactory.jstatic_cacheInterface) (ColorDelta.jm_getKey_2 l_rgb1 l_rgb2)))
        (if (null l_colorDelta)
            (progn
            (setf l_colorDelta (ColorDelta.jnew_2 l_rgb1 l_rgb2))))
        (cl-return-from jreturn l_colorDelta))))


(JR.classPackage "ColorDeltaFactory" "org.allbinary.media.image.comparison.color")

