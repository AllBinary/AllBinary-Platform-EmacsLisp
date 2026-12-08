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

(defclass ConstrainedMotionRectanglesResultsCacheSingleton (JObject)
  ((f_logUtil :initform nil)))

(defvar ConstrainedMotionRectanglesResultsCacheSingleton.jclinit_state nil)
(defun ConstrainedMotionRectanglesResultsCacheSingleton.jclinit ()
  (unless ConstrainedMotionRectanglesResultsCacheSingleton.jclinit_state
    (setf ConstrainedMotionRectanglesResultsCacheSingleton.jclinit_state t)
    (ConstrainedMotionRectanglesResultsCacheSingleton.jinitializer))
  nil)

(defvar ConstrainedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface :jnone)
(defun ConstrainedMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface ()
  (ConstrainedMotionRectanglesResultsCacheSingleton.jclinit)
  (when (eq ConstrainedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface :jnone) (setq ConstrainedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface nil) (setq ConstrainedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface nil))
  ConstrainedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface)
(defun ConstrainedMotionRectanglesResultsCacheSingleton.jset_cacheInterface (value)
  (ConstrainedMotionRectanglesResultsCacheSingleton.jclinit) (setq ConstrainedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface value))
(gv-define-simple-setter ConstrainedMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface ConstrainedMotionRectanglesResultsCacheSingleton.jset_cacheInterface)

    
(defun ConstrainedMotionRectanglesResultsCacheSingleton.jinitializer ()
  (let (l_logUtil l_commonStrings l_STATIC_BLOCK l_instance)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_STATIC_BLOCK "Static Block")
        (setf l_instance "MotionRectanglesResultsCacheSingleton")
        (condition-case jcaught (progn
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_START) l_instance l_STATIC_BLOCK)
            (setf (ConstrainedMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface) (CacheInterfaceFactory.jm_getInstance_2 (slot-value (CacheTypeFactory.jm_getInstance_0) 'f_CACHE) (slot-value (CachePolicyFactory.jm_getInstance_0) 'f_ONE_MINUTE_FIVE_MAX)))
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_END) l_instance l_STATIC_BLOCK)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) l_instance l_STATIC_BLOCK l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun ConstrainedMotionRectanglesResultsCacheSingleton.jnew_0 ()
  (ConstrainedMotionRectanglesResultsCacheSingleton.jclinit)
  (let ((this (make-instance 'ConstrainedMotionRectanglesResultsCacheSingleton)))
    (ConstrainedMotionRectanglesResultsCacheSingleton.jinit_0 this)
    this))

(defun ConstrainedMotionRectanglesResultsCacheSingleton.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ConstrainedMotionRectanglesResultsCacheSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ConstrainedMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface)))))


(JR.classPackage "ConstrainedMotionRectanglesResultsCacheSingleton" "org.allbinary.media.image.comparison.motion")

