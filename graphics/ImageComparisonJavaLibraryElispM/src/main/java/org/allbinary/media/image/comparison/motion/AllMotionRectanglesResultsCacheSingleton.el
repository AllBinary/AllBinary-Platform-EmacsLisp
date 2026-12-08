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

(defclass AllMotionRectanglesResultsCacheSingleton (JObject)
  ((f_logUtil :initform nil)))

(defvar AllMotionRectanglesResultsCacheSingleton.jclinit_state nil)
(defun AllMotionRectanglesResultsCacheSingleton.jclinit ()
  (unless AllMotionRectanglesResultsCacheSingleton.jclinit_state
    (setf AllMotionRectanglesResultsCacheSingleton.jclinit_state t)
    (AllMotionRectanglesResultsCacheSingleton.jinitializer))
  nil)

(defvar AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface :jnone)
(defun AllMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface ()
  (AllMotionRectanglesResultsCacheSingleton.jclinit)
  (when (eq AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface :jnone) (setq AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface nil) (setq AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface nil))
  AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface)
(defun AllMotionRectanglesResultsCacheSingleton.jset_cacheInterface (value)
  (AllMotionRectanglesResultsCacheSingleton.jclinit) (setq AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface value))
(gv-define-simple-setter AllMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface AllMotionRectanglesResultsCacheSingleton.jset_cacheInterface)

    
(defun AllMotionRectanglesResultsCacheSingleton.jinitializer ()
  (let (l_logUtil l_commonStrings l_STATIC_BLOCK l_instance)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_STATIC_BLOCK "Static Block")
        (setf l_instance "MotionRectanglesResultsCacheSingleton")
        (condition-case jcaught (progn
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_START) l_instance l_STATIC_BLOCK)
            (setf (AllMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface) (CacheInterfaceFactory.jm_getInstance_2 (slot-value (CacheTypeFactory.jm_getInstance_0) 'f_CACHE) (slot-value (CachePolicyFactory.jm_getInstance_0) 'f_ONE_MINUTE_FIVE_MAX)))
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_END) l_instance l_STATIC_BLOCK)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) l_instance l_STATIC_BLOCK l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun AllMotionRectanglesResultsCacheSingleton.jnew_0 ()
  (AllMotionRectanglesResultsCacheSingleton.jclinit)
  (let ((this (make-instance 'AllMotionRectanglesResultsCacheSingleton)))
    (AllMotionRectanglesResultsCacheSingleton.jinit_0 this)
    this))

(defun AllMotionRectanglesResultsCacheSingleton.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun AllMotionRectanglesResultsCacheSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface)))))


(JR.classPackage "AllMotionRectanglesResultsCacheSingleton" "org.allbinary.media.image.comparison.motion")

