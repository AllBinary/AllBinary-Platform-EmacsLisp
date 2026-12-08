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
;;;; package org.allbinary.game.displayable.canvas

(defclass FormUtil (JObject)
  ())

(defvar FormUtil.jcell_instance :jnone)
(defun FormUtil.jstatic_instance ()
  (when (eq FormUtil.jcell_instance :jnone) (setq FormUtil.jcell_instance nil) (setq FormUtil.jcell_instance (FormUtil.jnew_0)))
  FormUtil.jcell_instance)
(defun FormUtil.jset_instance (value) (setq FormUtil.jcell_instance value))
(gv-define-simple-setter FormUtil.jstatic_instance FormUtil.jset_instance)

(defun FormUtil.jnew_0 ()
  (let ((this (make-instance 'FormUtil)))
    (FormUtil.jinit_0 this)
    this))

(defun FormUtil.jinit_0 (this)
  this)

    
(defun FormUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FormUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_createFormRectangle_0) (cl-defgeneric jm_createFormRectangle_0 (this)))
(cl-defmethod jm_createFormRectangle_0 ((this FormUtil))
  (let (l_displayInfo l_pointFactory l_rectangle)
    (cl-block jreturn
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf l_pointFactory (PointFactory.jm_getInstance_0))
        (setf l_rectangle (Rectangle.jnew_3 (jm_createXY_2 l_pointFactory 30 10) (JR.i32 (- (jm_getLastWidth_0 l_displayInfo) 30)) (JR.i32 (- (jm_getLastHeight_0 l_displayInfo) 35))))
        (cl-return-from jreturn l_rectangle))))


(JR.classPackage "FormUtil" "org.allbinary.game.displayable.canvas")

