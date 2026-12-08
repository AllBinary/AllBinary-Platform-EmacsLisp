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
;;;; package org.allbinary.canvas

(defclass FullScreenUtil (JObject)
  ())

(defvar FullScreenUtil.jcell_instance :jnone)
(defun FullScreenUtil.jstatic_instance ()
  (when (eq FullScreenUtil.jcell_instance :jnone) (setq FullScreenUtil.jcell_instance nil) (setq FullScreenUtil.jcell_instance (FullScreenUtil.jnew_0)))
  FullScreenUtil.jcell_instance)
(defun FullScreenUtil.jset_instance (value) (setq FullScreenUtil.jcell_instance value))
(gv-define-simple-setter FullScreenUtil.jstatic_instance FullScreenUtil.jset_instance)

(defun FullScreenUtil.jnew_0 ()
  (let ((this (make-instance 'FullScreenUtil)))
    (FullScreenUtil.jinit_0 this)
    this))

(defun FullScreenUtil.jinit_0 (this)
  this)

    
(defun FullScreenUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FullScreenUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_initOnRun_2) (cl-defgeneric jm_initOnRun_2 (this p1 p2)))
(cl-defmethod jm_initOnRun_2 ((this FullScreenUtil) l_fullScreenInterface l_commandListener)
  (let ()
    (cl-block jreturn
        (jm_waitOnNotify_1 l_fullScreenInterface 0)
        (if (not (null l_commandListener))
            (progn
            (jm_init_1 this l_fullScreenInterface))))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this FullScreenUtil) l_fullScreenInterface)
  (let (l_mainFeatureFactory l_features)
    (cl-block jreturn
        (setf l_mainFeatureFactory (MainFeatureFactory.jm_getInstance_0))
        (setf l_features (Features.jm_getInstance_0))
        (if (jm_isFeature_1 l_features (slot-value l_mainFeatureFactory 'f_FULL_SCREEN))
            (progn
            (jm_setFullScreenMode_1 l_fullScreenInterface t))
            (progn
            (jm_setFullScreenMode_1 l_fullScreenInterface nil))))))

    
(unless (fboundp 'jm_isScreenChange_1) (cl-defgeneric jm_isScreenChange_1 (this p1)))
(cl-defmethod jm_isScreenChange_1 ((this FullScreenUtil) l_isFullScreen)
  (let (l_mainFeatureFactory l_features)
    (cl-block jreturn
        (setf l_mainFeatureFactory (MainFeatureFactory.jm_getInstance_0))
        (setf l_features (Features.jm_getInstance_0))
        (if (not (eq (jm_isFeature_1 l_features (slot-value l_mainFeatureFactory 'f_FULL_SCREEN)) l_isFullScreen))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isScreenChangeCanvas_1) (cl-defgeneric jm_isScreenChangeCanvas_1 (this p1)))
(cl-defmethod jm_isScreenChangeCanvas_1 ((this FullScreenUtil) l_fullScreenInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isScreenChange_1 this (jm_isFullScreenMode_0 l_fullScreenInterface))))))


(JR.classPackage "FullScreenUtil" "org.allbinary.canvas")

