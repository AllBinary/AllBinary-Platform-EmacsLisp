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
;;;; package org.allbinary.input.media.image.capture

(defclass CapturedBufferedImagesCacheSingleton (JObject)
  ((f_logUtil :initform nil)))

(defvar CapturedBufferedImagesCacheSingleton.jclinit_state nil)
(defun CapturedBufferedImagesCacheSingleton.jclinit ()
  (unless CapturedBufferedImagesCacheSingleton.jclinit_state
    (setf CapturedBufferedImagesCacheSingleton.jclinit_state t)
    (CapturedBufferedImagesCacheSingleton.jinitializer))
  nil)

(defvar CapturedBufferedImagesCacheSingleton.jcell_cacheInterface :jnone)
(defun CapturedBufferedImagesCacheSingleton.jstatic_cacheInterface ()
  (CapturedBufferedImagesCacheSingleton.jclinit)
  (when (eq CapturedBufferedImagesCacheSingleton.jcell_cacheInterface :jnone) (setq CapturedBufferedImagesCacheSingleton.jcell_cacheInterface nil) (setq CapturedBufferedImagesCacheSingleton.jcell_cacheInterface nil))
  CapturedBufferedImagesCacheSingleton.jcell_cacheInterface)
(defun CapturedBufferedImagesCacheSingleton.jset_cacheInterface (value)
  (CapturedBufferedImagesCacheSingleton.jclinit) (setq CapturedBufferedImagesCacheSingleton.jcell_cacheInterface value))
(gv-define-simple-setter CapturedBufferedImagesCacheSingleton.jstatic_cacheInterface CapturedBufferedImagesCacheSingleton.jset_cacheInterface)

    
(defun CapturedBufferedImagesCacheSingleton.jnew_0 ()
  (CapturedBufferedImagesCacheSingleton.jclinit)
  (let ((this (make-instance 'CapturedBufferedImagesCacheSingleton)))
    (CapturedBufferedImagesCacheSingleton.jinit_0 this)
    this))

(defun CapturedBufferedImagesCacheSingleton.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun CapturedBufferedImagesCacheSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CapturedBufferedImagesCacheSingleton.jstatic_cacheInterface)))))

    
(defun CapturedBufferedImagesCacheSingleton.jinitializer ()
  (let (l_logUtil l_commonStrings l_STATIC_BLOCK l_instance)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_STATIC_BLOCK "Static Block")
        (setf l_instance "CapturedBufferedImagesCacheSingleton")
        (condition-case jcaught (progn
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_START) l_instance l_STATIC_BLOCK)
            (setf (CapturedBufferedImagesCacheSingleton.jstatic_cacheInterface) (CacheInterfaceFactory.jm_getInstance_2 (slot-value (CacheTypeFactory.jm_getInstance_0) 'f_SET) (slot-value (CachePolicyFactory.jm_getInstance_0) 'f_ONE_MINUTE_FIVE_MAX)))
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_END) l_instance l_STATIC_BLOCK)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) l_instance l_STATIC_BLOCK l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "CapturedBufferedImagesCacheSingleton" "org.allbinary.input.media.image.capture")

