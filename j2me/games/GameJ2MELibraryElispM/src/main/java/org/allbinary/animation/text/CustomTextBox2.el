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
;;;; package org.allbinary.animation.text

(defclass CustomTextBox2 (CustomTextBox)
  ())

    
(defun CustomTextBox2.jnew_8 (l_cmdListener l_label l_text l_maxSize l_constraints l_font l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'CustomTextBox2)))
    (CustomTextBox2.jinit_8 this l_cmdListener l_label l_text l_maxSize l_constraints l_font l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun CustomTextBox2.jinit_8 (this l_cmdListener l_label l_text l_maxSize l_constraints l_font l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CustomTextBox" 8 this l_cmdListener l_label l_text l_maxSize l_constraints l_font l_backgroundBasicColor l_foregroundBasicColor) nil)
        (jm_setFocus_1 (jm_getTextFieldItem_0 this) t)))
  this)
(JR.inheritStatics "CustomTextBox2" "CustomTextBox")


(JR.classPackage "CustomTextBox2" "org.allbinary.animation.text")

