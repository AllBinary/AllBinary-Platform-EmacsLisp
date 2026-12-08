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
;;;; package org.allbinary.animation.caption

(defclass CaptionAnimationHelperBase (Animation)
  ())

(defvar CaptionAnimationHelperBase.jcell_INSTANCE :jnone)
(defun CaptionAnimationHelperBase.jstatic_INSTANCE ()
  (when (eq CaptionAnimationHelperBase.jcell_INSTANCE :jnone) (setq CaptionAnimationHelperBase.jcell_INSTANCE nil) (setq CaptionAnimationHelperBase.jcell_INSTANCE (CaptionAnimationHelperBase.jnew_0)))
  CaptionAnimationHelperBase.jcell_INSTANCE)
(defun CaptionAnimationHelperBase.jset_INSTANCE (value) (setq CaptionAnimationHelperBase.jcell_INSTANCE value))
(gv-define-simple-setter CaptionAnimationHelperBase.jstatic_INSTANCE CaptionAnimationHelperBase.jset_INSTANCE)

(defun CaptionAnimationHelperBase.jnew_0 ()
  (let ((this (make-instance 'CaptionAnimationHelperBase)))
    (CaptionAnimationHelperBase.jinit_0 this)
    this))

(defun CaptionAnimationHelperBase.jinit_0 (this)
  (JR.superInit "Animation" 0 this)
  this)

    
(unless (fboundp 'jm_isShowing_0) (cl-defgeneric jm_isShowing_0 (this)))
(cl-defmethod jm_isShowing_0 ((this CaptionAnimationHelperBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_tick_0) (cl-defgeneric jm_tick_0 (this)))
(cl-defmethod jm_tick_0 ((this CaptionAnimationHelperBase))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this CaptionAnimationHelperBase) l_message l_basicColor)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this CaptionAnimationHelperBase) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))
(JR.inheritStatics "CaptionAnimationHelperBase" "Animation")


(JR.classPackage "CaptionAnimationHelperBase" "org.allbinary.animation.caption")

