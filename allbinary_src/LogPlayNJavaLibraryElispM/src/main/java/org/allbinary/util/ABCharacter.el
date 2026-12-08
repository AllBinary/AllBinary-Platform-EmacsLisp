;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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
;;;; package org.allbinary.util

(defclass ABCharacter (JObject)
  ())

(defun ABCharacter.jnew_0 ()
  (let ((this (make-instance 'ABCharacter)))
    (ABCharacter.jinit_0 this)
    this))

(defun ABCharacter.jinit_0 (this)
  this)

    
(defun ABCharacter.jm_toString_1 (l_ch)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.charString l_ch)))))


(JR.classPackage "ABCharacter" "org.allbinary.util")

