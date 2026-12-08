;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.graphics.font

(defclass MyFontProcessor (JObject)
  ())

(defvar MyFontProcessor.jcell_instance :jnone)
(defun MyFontProcessor.jstatic_instance ()
  (when (eq MyFontProcessor.jcell_instance :jnone) (setq MyFontProcessor.jcell_instance nil) (setq MyFontProcessor.jcell_instance (MyFontProcessor.jnew_0)))
  MyFontProcessor.jcell_instance)
(defun MyFontProcessor.jset_instance (value) (setq MyFontProcessor.jcell_instance value))
(gv-define-simple-setter MyFontProcessor.jstatic_instance MyFontProcessor.jset_instance)

(defun MyFontProcessor.jnew_0 ()
  (let ((this (make-instance 'MyFontProcessor)))
    (MyFontProcessor.jinit_0 this)
    this))

(defun MyFontProcessor.jinit_0 (this)
  this)

    
(defun MyFontProcessor.jm_defaultCharWidth_1 (l_font)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_charWidth_1 l_font ?C)))))

    
(defun MyFontProcessor.jm_defaultStringWidth_2 (l_font l_size)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (* (MyFontProcessor.jm_defaultCharWidth_1 l_font) l_size))))))

    
(defun MyFontProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MyFontProcessor.jstatic_instance)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this MyFontProcessor) l_graphics)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "MyFontProcessor" "org.allbinary.graphics.font")

