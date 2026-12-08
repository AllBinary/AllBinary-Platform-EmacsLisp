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
;;;; package org.allbinary.media.image.cache

(defclass BufferedImagePoolSingleton (JObject)
  ())

(defvar BufferedImagePoolSingleton.jclinit_state nil)
(defun BufferedImagePoolSingleton.jclinit ()
  (unless BufferedImagePoolSingleton.jclinit_state
    (setf BufferedImagePoolSingleton.jclinit_state t)
    (BufferedImagePoolSingleton.jinitializer))
  nil)

(defvar BufferedImagePoolSingleton.jcell_poolInterface :jnone)
(defun BufferedImagePoolSingleton.jstatic_poolInterface ()
  (BufferedImagePoolSingleton.jclinit)
  (when (eq BufferedImagePoolSingleton.jcell_poolInterface :jnone) (setq BufferedImagePoolSingleton.jcell_poolInterface nil) (setq BufferedImagePoolSingleton.jcell_poolInterface nil))
  BufferedImagePoolSingleton.jcell_poolInterface)
(defun BufferedImagePoolSingleton.jset_poolInterface (value)
  (BufferedImagePoolSingleton.jclinit) (setq BufferedImagePoolSingleton.jcell_poolInterface value))
(gv-define-simple-setter BufferedImagePoolSingleton.jstatic_poolInterface BufferedImagePoolSingleton.jset_poolInterface)

    
(defun BufferedImagePoolSingleton.jinitializer ()
  (let (l_logUtil l_commonStrings l_STATIC_BLOCK l_instance)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_STATIC_BLOCK "Static Block")
        (setf l_instance "BufferedImagePoolSingleton")
        (condition-case jcaught (progn
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_START) l_instance l_STATIC_BLOCK)
            (setf (BufferedImagePoolSingleton.jstatic_poolInterface) (PoolInterfaceFactory.jm_getInstance_3 (BufferedImageCacheableFactory.jnew_0) (slot-value (PoolTypeFactory.jm_getInstance_0) 'f_VECTOR_POOL) (slot-value (CachePolicyFactory.jm_getInstance_0) 'f_MAX_TIME_THOUSAND_MAX)))
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_END) l_instance l_STATIC_BLOCK)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) l_instance l_STATIC_BLOCK l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun BufferedImagePoolSingleton.jnew_0 ()
  (BufferedImagePoolSingleton.jclinit)
  (let ((this (make-instance 'BufferedImagePoolSingleton)))
    (BufferedImagePoolSingleton.jinit_0 this)
    this))

(defun BufferedImagePoolSingleton.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun BufferedImagePoolSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BufferedImagePoolSingleton.jstatic_poolInterface)))))


(JR.classPackage "BufferedImagePoolSingleton" "org.allbinary.media.image.cache")

