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
;;;; package org.allbinary.graphics

(defclass ScreenListenerInterface (JObject)
  ())

(defun ScreenListenerInterface.jnew_0 ()
  (let ((this (make-instance 'ScreenListenerInterface)))
    (ScreenListenerInterface.jinit_0 this)
    this))

(defun ScreenListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onFullScreen_1) (cl-defgeneric jm_onFullScreen_1 (this p1)))
(cl-defmethod jm_onFullScreen_1 ((this ScreenListenerInterface) l_isFullScreen)
  (JR.throw (JR.newException "AbstractMethodError" "onFullScreen")))

    
(unless (fboundp 'jm_onFullScreenDisplay_0) (cl-defgeneric jm_onFullScreenDisplay_0 (this)))
(cl-defmethod jm_onFullScreenDisplay_0 ((this ScreenListenerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "onFullScreenDisplay")))


(JR.classPackage "ScreenListenerInterface" "org.allbinary.graphics")

