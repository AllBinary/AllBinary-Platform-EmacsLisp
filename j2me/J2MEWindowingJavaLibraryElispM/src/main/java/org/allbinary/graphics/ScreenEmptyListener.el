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

(defclass ScreenEmptyListener (JObject)
  ())

(JR.registerInterfaces (quote ScreenEmptyListener) (quote (ScreenListenerInterface )))

(defun ScreenEmptyListener.jnew_0 ()
  (let ((this (make-instance 'ScreenEmptyListener)))
    (ScreenEmptyListener.jinit_0 this)
    this))

(defun ScreenEmptyListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onFullScreen_1) (cl-defgeneric jm_onFullScreen_1 (this p1)))
(cl-defmethod jm_onFullScreen_1 ((this ScreenEmptyListener) l_isFullScreen)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onFullScreenDisplay_0) (cl-defgeneric jm_onFullScreenDisplay_0 (this)))
(cl-defmethod jm_onFullScreenDisplay_0 ((this ScreenEmptyListener))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "ScreenEmptyListener" "ScreenListenerInterface")


(JR.classPackage "ScreenEmptyListener" "org.allbinary.graphics")

