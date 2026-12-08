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
;;;; package org.allbinary.graphics.form.item.validation

(defclass PasswordValidator (TextFieldItemValidator)
  ())

    
(defun PasswordValidator.jnew_4 (l_textFieldItem l_min l_max l_allowOnEmpty)
  (let ((this (make-instance 'PasswordValidator)))
    (PasswordValidator.jinit_4 this l_textFieldItem l_min l_max l_allowOnEmpty)
    this))

(defun PasswordValidator.jinit_4 (this l_textFieldItem l_min l_max l_allowOnEmpty)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TextFieldItemValidator" 4 this l_textFieldItem l_min l_max l_allowOnEmpty) nil)))
  this)
(JR.inheritStatics "PasswordValidator" "TextFieldItemValidator")


(JR.classPackage "PasswordValidator" "org.allbinary.graphics.form.item.validation")

