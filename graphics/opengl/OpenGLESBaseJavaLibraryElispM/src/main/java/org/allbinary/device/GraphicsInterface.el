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
;;;; package org.allbinary.device

(defclass GraphicsInterface (JObject)
  ())

(defun GraphicsInterface.jnew_0 ()
  (let ((this (make-instance 'GraphicsInterface)))
    (GraphicsInterface.jinit_0 this)
    this))

(defun GraphicsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setFontDebug_2) (cl-defgeneric jm_setFontDebug_2 (this p1 p2)))
(cl-defmethod jm_setFontDebug_2 ((this GraphicsInterface) l_font l_fontDebug)
  (JR.throw (JR.newException "AbstractMethodError" "setFontDebug")))


(JR.classPackage "GraphicsInterface" "org.allbinary.device")

