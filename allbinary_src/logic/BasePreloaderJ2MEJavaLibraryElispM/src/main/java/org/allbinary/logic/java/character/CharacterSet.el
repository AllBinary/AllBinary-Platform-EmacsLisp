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
;;;; package org.allbinary.logic.java.character

;import java.nio.charset.Charset;
(defclass CharacterSet (JObject)
  ())

    
(defun CharacterSet.jnew_0 ()
  (let ((this (make-instance 'CharacterSet)))
    (CharacterSet.jinit_0 this)
    this))

(defun CharacterSet.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this CharacterSet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "Default Character Set: Empty Implementation"))))


(JR.classPackage "CharacterSet" "org.allbinary.logic.java.character")

