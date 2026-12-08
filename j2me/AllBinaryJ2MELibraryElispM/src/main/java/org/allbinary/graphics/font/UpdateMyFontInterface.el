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

(defclass UpdateMyFontInterface (JObject)
  ())

(defun UpdateMyFontInterface.jnew_0 ()
  (let ((this (make-instance 'UpdateMyFontInterface)))
    (UpdateMyFontInterface.jinit_0 this)
    this))

(defun UpdateMyFontInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this UpdateMyFontInterface) l_graphics)
  (JR.throw (JR.newException "AbstractMethodError" "updateMeasurement")))


(JR.classPackage "UpdateMyFontInterface" "org.allbinary.graphics.font")

