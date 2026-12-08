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
;;;; package org.allbinary.media.image.comparison

(defclass ImageComparisonResultCacheSingleton (JObject)
  ((f_logUtil :initform nil)))

(defvar ImageComparisonResultCacheSingleton.jclinit_state nil)
(defun ImageComparisonResultCacheSingleton.jclinit ()
  (unless ImageComparisonResultCacheSingleton.jclinit_state
    (setf ImageComparisonResultCacheSingleton.jclinit_state t)
    (ImageComparisonResultCacheSingleton.jinitializer))
  nil)

(defvar ImageComparisonResultCacheSingleton.jcell_cacheInterface :jnone)
(defun ImageComparisonResultCacheSingleton.jstatic_cacheInterface ()
  (ImageComparisonResultCacheSingleton.jclinit)
  (when (eq ImageComparisonResultCacheSingleton.jcell_cacheInterface :jnone) (setq ImageComparisonResultCacheSingleton.jcell_cacheInterface nil) (setq ImageComparisonResultCacheSingleton.jcell_cacheInterface nil))
  ImageComparisonResultCacheSingleton.jcell_cacheInterface)
(defun ImageComparisonResultCacheSingleton.jset_cacheInterface (value)
  (ImageComparisonResultCacheSingleton.jclinit) (setq ImageComparisonResultCacheSingleton.jcell_cacheInterface value))
(gv-define-simple-setter ImageComparisonResultCacheSingleton.jstatic_cacheInterface ImageComparisonResultCacheSingleton.jset_cacheInterface)

    
(defun ImageComparisonResultCacheSingleton.jinitializer ()
  (let (l_logUtil l_commonStrings l_STATIC_BLOCK l_instance)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_STATIC_BLOCK "Static Block")
        (setf l_instance "ImageComparisonCacheSingleton")
        (condition-case jcaught (progn
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_START) l_instance l_STATIC_BLOCK)
            (setf (ImageComparisonResultCacheSingleton.jstatic_cacheInterface) (CacheInterfaceFactory.jm_getInstance_2 (slot-value (CacheTypeFactory.jm_getInstance_0) 'f_CACHE) (slot-value (CachePolicyFactory.jm_getInstance_0) 'f_ONE_MINUTE_FIVE_MAX)))
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_END) l_instance l_STATIC_BLOCK)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) l_instance l_STATIC_BLOCK l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun ImageComparisonResultCacheSingleton.jnew_0 ()
  (ImageComparisonResultCacheSingleton.jclinit)
  (let ((this (make-instance 'ImageComparisonResultCacheSingleton)))
    (ImageComparisonResultCacheSingleton.jinit_0 this)
    this))

(defun ImageComparisonResultCacheSingleton.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ImageComparisonResultCacheSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageComparisonResultCacheSingleton.jstatic_cacheInterface)))))


(JR.classPackage "ImageComparisonResultCacheSingleton" "org.allbinary.media.image.comparison")

