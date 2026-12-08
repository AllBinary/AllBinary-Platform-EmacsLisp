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
;;;; package org.allbinary.graphics.threed

(defclass RatioProcessor (JObject)
  ())

(defun RatioProcessor.jnew_0 ()
  (let ((this (make-instance 'RatioProcessor)))
    (RatioProcessor.jinit_0 this)
    this))

(defun RatioProcessor.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setCustom_3) (cl-defgeneric jm_setCustom_3 (this p1 p2 p3)))
(cl-defmethod jm_setCustom_3 ((this RatioProcessor) l_width l_height l_ratio)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "RatioProcessor" "org.allbinary.graphics.threed")

