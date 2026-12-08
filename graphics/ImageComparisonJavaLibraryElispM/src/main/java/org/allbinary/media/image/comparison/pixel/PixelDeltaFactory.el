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
;;;; package org.allbinary.media.image.comparison.pixel

(defclass PixelDeltaFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar PixelDeltaFactory.jclinit_state nil)
(defun PixelDeltaFactory.jclinit ()
  (unless PixelDeltaFactory.jclinit_state
    (setf PixelDeltaFactory.jclinit_state t)
    (PixelDeltaFactory.jinitializer))
  nil)

(defvar PixelDeltaFactory.jcell_cacheInterface :jnone)
(defun PixelDeltaFactory.jstatic_cacheInterface ()
  (PixelDeltaFactory.jclinit)
  (when (eq PixelDeltaFactory.jcell_cacheInterface :jnone) (setq PixelDeltaFactory.jcell_cacheInterface nil) (setq PixelDeltaFactory.jcell_cacheInterface nil))
  PixelDeltaFactory.jcell_cacheInterface)
(defun PixelDeltaFactory.jset_cacheInterface (value)
  (PixelDeltaFactory.jclinit) (setq PixelDeltaFactory.jcell_cacheInterface value))
(gv-define-simple-setter PixelDeltaFactory.jstatic_cacheInterface PixelDeltaFactory.jset_cacheInterface)

    
(defun PixelDeltaFactory.jinitializer ()
  (let (l_logUtil l_commonStrings l_STATIC_BLOCK l_instance)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_STATIC_BLOCK "Static Block")
        (setf l_instance "PixelDeltaFactory")
        (condition-case jcaught (progn
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_START) l_instance l_STATIC_BLOCK)
            (setf (PixelDeltaFactory.jstatic_cacheInterface) (CacheInterfaceFactory.jm_getInstance_2 (slot-value (CacheTypeFactory.jm_getInstance_0) 'f_CACHE) (slot-value (CachePolicyFactory.jm_getInstance_0) 'f_THIRTY_MINUTES_TEN_THOUSAND_MAX)))
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_END) l_instance l_STATIC_BLOCK)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) l_instance l_STATIC_BLOCK l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun PixelDeltaFactory.jnew_0 ()
  (PixelDeltaFactory.jclinit)
  (let ((this (make-instance 'PixelDeltaFactory)))
    (PixelDeltaFactory.jinit_0 this)
    this))

(defun PixelDeltaFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun PixelDeltaFactory.jm_getInstance_4 (l_x l_y l_rgb1 l_rgb2)
  (let (l_point l_colorDelta l_pixelDelta)
    (cl-block jreturn
        (setf l_point (jm_createXY_2 (PointFactory.jm_getInstance_0) l_x l_y))
        (setf l_colorDelta (ColorDeltaFactory.jm_getInstance_2 l_rgb1 l_rgb2))
        (setf l_pixelDelta (jm_get_1 (PixelDeltaFactory.jstatic_cacheInterface) (PixelDelta.jm_getKey_2 l_point l_colorDelta)))
        (if (null l_pixelDelta)
            (progn
            (setf l_pixelDelta (PixelDelta.jnew_2 l_point l_colorDelta))))
        (cl-return-from jreturn l_pixelDelta))))


(JR.classPackage "PixelDeltaFactory" "org.allbinary.media.image.comparison.pixel")

