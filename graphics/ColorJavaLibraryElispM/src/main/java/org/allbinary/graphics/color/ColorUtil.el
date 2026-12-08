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
;;;; package org.allbinary.graphics.color

(defclass ColorUtil (JObject)
  ())

(defvar ColorUtil.jcell_instance :jnone)
(defun ColorUtil.jstatic_instance ()
  (when (eq ColorUtil.jcell_instance :jnone) (setq ColorUtil.jcell_instance nil) (setq ColorUtil.jcell_instance (ColorUtil.jnew_0)))
  ColorUtil.jcell_instance)
(defun ColorUtil.jset_instance (value) (setq ColorUtil.jcell_instance value))
(gv-define-simple-setter ColorUtil.jstatic_instance ColorUtil.jset_instance)

(defun ColorUtil.jnew_0 ()
  (let ((this (make-instance 'ColorUtil)))
    (ColorUtil.jinit_0 this)
    this))

(defun ColorUtil.jinit_0 (this)
  this)

    
(defun ColorUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ColorUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_isGreyishOrWhiteLike_1) (cl-defgeneric jm_isGreyishOrWhiteLike_1 (this p1)))
(cl-defmethod jm_isGreyishOrWhiteLike_1 ((this ColorUtil) l_color)
  (let ()
    (cl-block jreturn
        (if (or (or (> (abs (JR.i32 (- (jm_getRed_0 l_color) (jm_getGreen_0 l_color)))) 20) (> (abs (JR.i32 (- (jm_getRed_0 l_color) (jm_getBlue_0 l_color)))) 20)) (> (abs (JR.i32 (- (jm_getGreen_0 l_color) (jm_getBlue_0 l_color)))) 20))
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isDark_1) (cl-defgeneric jm_isDark_1 (this p1)))
(cl-defmethod jm_isDark_1 ((this ColorUtil) l_color)
  (let ()
    (cl-block jreturn
        (if (and (and (< (jm_getRed_0 l_color) #x77) (< (jm_getRed_0 l_color) #x77)) (< (jm_getRed_0 l_color) #x77))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))


(JR.classPackage "ColorUtil" "org.allbinary.graphics.color")

