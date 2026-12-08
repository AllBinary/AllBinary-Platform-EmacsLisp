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
;;;; package org.allbinary.media.image.comparison.motion

(defclass ConsolidatedMotionRectanglesResultsCacheSingleton (JObject)
  ((f_logUtil :initform nil)))

(defvar ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit_state nil)
(defun ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit ()
  (unless ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit_state
    (setf ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit_state t)
    (ConsolidatedMotionRectanglesResultsCacheSingleton.jinitializer))
  nil)

(defvar ConsolidatedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface :jnone)
(defun ConsolidatedMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface ()
  (ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit)
  (when (eq ConsolidatedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface :jnone) (setq ConsolidatedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface nil) (setq ConsolidatedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface nil))
  ConsolidatedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface)
(defun ConsolidatedMotionRectanglesResultsCacheSingleton.jset_cacheInterface (value)
  (ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit) (setq ConsolidatedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface value))
(gv-define-simple-setter ConsolidatedMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface ConsolidatedMotionRectanglesResultsCacheSingleton.jset_cacheInterface)

    
(defun ConsolidatedMotionRectanglesResultsCacheSingleton.jinitializer ()
  (let (l_logUtil l_commonStrings l_STATIC_BLOCK l_instance)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_STATIC_BLOCK "Static Block")
        (setf l_instance "MotionRectanglesResultsCacheSingleton")
        (condition-case jcaught (progn
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_START) l_instance l_STATIC_BLOCK)
            (setf (ConsolidatedMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface) (CacheInterfaceFactory.jm_getInstance_2 (slot-value (CacheTypeFactory.jm_getInstance_0) 'f_CACHE) (slot-value (CachePolicyFactory.jm_getInstance_0) 'f_ONE_MINUTE_FIVE_MAX)))
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_END) l_instance l_STATIC_BLOCK)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) l_instance l_STATIC_BLOCK l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun ConsolidatedMotionRectanglesResultsCacheSingleton.jnew_0 ()
  (ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit)
  (let ((this (make-instance 'ConsolidatedMotionRectanglesResultsCacheSingleton)))
    (ConsolidatedMotionRectanglesResultsCacheSingleton.jinit_0 this)
    this))

(defun ConsolidatedMotionRectanglesResultsCacheSingleton.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ConsolidatedMotionRectanglesResultsCacheSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ConsolidatedMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface)))))


(JR.classPackage "ConsolidatedMotionRectanglesResultsCacheSingleton" "org.allbinary.media.image.comparison.motion")

