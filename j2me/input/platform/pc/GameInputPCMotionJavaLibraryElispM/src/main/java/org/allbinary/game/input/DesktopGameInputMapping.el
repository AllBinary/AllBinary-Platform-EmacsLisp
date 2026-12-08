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
;;;; package org.allbinary.game.input

(defclass DesktopGameInputMapping (PCGameInputMapping)
  ())

(defun DesktopGameInputMapping.jnew_0 ()
  (let ((this (make-instance 'DesktopGameInputMapping)))
    (DesktopGameInputMapping.jinit_0 this)
    this))

(defun DesktopGameInputMapping.jinit_0 (this)
  (JR.superInit "PCGameInputMapping" 0 this)
  this)

    
(unless (fboundp 'jm_getDefault_0) (cl-defgeneric jm_getDefault_0 (this)))
(cl-defmethod jm_getDefault_0 ((this DesktopGameInputMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getInputMapping_0 (DesktopDefaultGameInputMapping.jnew_0))))))
(JR.inheritStatics "DesktopGameInputMapping" "PCGameInputMapping")


(JR.classPackage "DesktopGameInputMapping" "org.allbinary.game.input")

