;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.displayable

(defclass RepaintBehavior (JObject)
  ((f_logUtil :initform nil)
   (f_NAME :initform nil)))

(defvar RepaintBehavior.jcell_instance :jnone)
(defun RepaintBehavior.jstatic_instance ()
  (when (eq RepaintBehavior.jcell_instance :jnone) (setq RepaintBehavior.jcell_instance nil) (setq RepaintBehavior.jcell_instance (RepaintBehavior.jnew_0)))
  RepaintBehavior.jcell_instance)
(defun RepaintBehavior.jset_instance (value) (setq RepaintBehavior.jcell_instance value))
(gv-define-simple-setter RepaintBehavior.jstatic_instance RepaintBehavior.jset_instance)

(defun RepaintBehavior.jnew_0 ()
  (let ((this (make-instance 'RepaintBehavior)))
    (RepaintBehavior.jinit_0 this)
    this))

(defun RepaintBehavior.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_NAME) "RepaintBehavior")
  this)

    
(defun RepaintBehavior.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RepaintBehavior.jstatic_instance)))))

    
(unless (fboundp 'jm_repaint_1) (cl-defgeneric jm_repaint_1 (this p1)))
(cl-defmethod jm_repaint_1 ((this RepaintBehavior) l_canvas)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onChangeRepaint_1) (cl-defgeneric jm_onChangeRepaint_1 (this p1)))
(cl-defmethod jm_onChangeRepaint_1 ((this RepaintBehavior) l_canvas)
  (let (l_features l_openGLFeatureFactory l_thread)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (setf l_openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (if (jm_isFeature_1 l_features (slot-value l_openGLFeatureFactory 'f_OPENGL))
            (progn
            (jm_process_0 (DisplayInfoSingleton.jm_getInstance_0)))
            (progn
            (setf l_thread (Thread.jnew_2 (RepaintRunnable.jnew_1 l_canvas) (JR.lexicalField this 'f_NAME)))
            (jm_start_0 l_thread))))))


(JR.classPackage "RepaintBehavior" "org.allbinary.game.displayable")

