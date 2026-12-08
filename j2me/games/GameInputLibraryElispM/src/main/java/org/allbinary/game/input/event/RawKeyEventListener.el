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
;;;; package org.allbinary.game.input.event

(defclass RawKeyEventListener (JObject)
  ())

(defun RawKeyEventListener.jnew_0 ()
  (let ((this (make-instance 'RawKeyEventListener)))
    (RawKeyEventListener.jinit_0 this)
    this))

(defun RawKeyEventListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onEventRaw_3) (cl-defgeneric jm_onEventRaw_3 (this p1 p2 p3)))
(cl-defmethod jm_onEventRaw_3 ((this RawKeyEventListener) l_keyCode l_deviceId l_repeated)
  (JR.throw (JR.newException "AbstractMethodError" "onEventRaw")))


(JR.classPackage "RawKeyEventListener" "org.allbinary.game.input.event")

