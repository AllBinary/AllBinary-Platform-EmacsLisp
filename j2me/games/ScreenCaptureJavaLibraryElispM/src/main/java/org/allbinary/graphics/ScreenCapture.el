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

(defclass ScreenCapture (JObject)
  ())

(defun ScreenCapture.jnew_0 ()
  (let ((this (make-instance 'ScreenCapture)))
    (ScreenCapture.jinit_0 this)
    this))

(defun ScreenCapture.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_saveFrame_0) (cl-defgeneric jm_saveFrame_0 (this)))
(cl-defmethod jm_saveFrame_0 ((this ScreenCapture))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_startRecording_0) (cl-defgeneric jm_startRecording_0 (this)))
(cl-defmethod jm_startRecording_0 ((this ScreenCapture))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_endRecording_0) (cl-defgeneric jm_endRecording_0 (this)))
(cl-defmethod jm_endRecording_0 ((this ScreenCapture))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ScreenCapture" "org.allbinary.graphics")

