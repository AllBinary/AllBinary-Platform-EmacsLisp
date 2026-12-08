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

(defclass AlwaysRepaintBehavior (RepaintBehavior)
  ((f_NAME :initform nil)))

(defvar AlwaysRepaintBehavior.jcell_instanceC :jnone)
(defun AlwaysRepaintBehavior.jstatic_instanceC ()
  (when (eq AlwaysRepaintBehavior.jcell_instanceC :jnone) (setq AlwaysRepaintBehavior.jcell_instanceC nil) (setq AlwaysRepaintBehavior.jcell_instanceC (AlwaysRepaintBehavior.jnew_0)))
  AlwaysRepaintBehavior.jcell_instanceC)
(defun AlwaysRepaintBehavior.jset_instanceC (value) (setq AlwaysRepaintBehavior.jcell_instanceC value))
(gv-define-simple-setter AlwaysRepaintBehavior.jstatic_instanceC AlwaysRepaintBehavior.jset_instanceC)

(defun AlwaysRepaintBehavior.jnew_0 ()
  (let ((this (make-instance 'AlwaysRepaintBehavior)))
    (AlwaysRepaintBehavior.jinit_0 this)
    this))

(defun AlwaysRepaintBehavior.jinit_0 (this)
  (JR.superInit "RepaintBehavior" 0 this)
    (setf (slot-value this 'f_NAME) "AlwaysRepaintBehavior")
  this)

    
(defun AlwaysRepaintBehavior.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AlwaysRepaintBehavior.jstatic_instanceC)))))

    
(unless (fboundp 'jm_repaint_1) (cl-defgeneric jm_repaint_1 (this p1)))
(cl-defmethod jm_repaint_1 ((this AlwaysRepaintBehavior) l_canvas)
  (if (or (and l_canvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'Canvas) (not (JR.instanceOf l_canvas 'Canvas)))) (cl-call-next-method)
  (let (l_features l_openGLFeatureFactory l_thread)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (setf l_openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (if (jm_isFeature_1 l_features (slot-value l_openGLFeatureFactory 'f_OPENGL))
            (progn
            (jm_process_0 (DisplayInfoSingleton.jm_getInstance_0)))
            (progn
            (setf l_thread (Thread.jnew_2 (RepaintRunnable.jnew_1 l_canvas) (JR.lexicalField this 'f_NAME)))
            (jm_start_0 l_thread)))))))

    
(unless (fboundp 'jm_onChangeRepaint_1) (cl-defgeneric jm_onChangeRepaint_1 (this p1)))
(cl-defmethod jm_onChangeRepaint_1 ((this AlwaysRepaintBehavior) l_canvas)
  (if (or (and l_canvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'Canvas) (not (JR.instanceOf l_canvas 'Canvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))
(JR.inheritStatics "AlwaysRepaintBehavior" "RepaintBehavior")


(JR.classPackage "AlwaysRepaintBehavior" "org.allbinary.game.displayable")

