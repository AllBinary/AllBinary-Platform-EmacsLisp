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
;;;; package org.allbinary.input.media.image.capture

(defclass CaptureWorkerInterface (JObject)
  ())

(JR.registerInterfaces (quote CaptureWorkerInterface) (quote (RunnableInterface BasicEventHandlerInterface )))

(defun CaptureWorkerInterface.jnew_0 ()
  (let ((this (make-instance 'CaptureWorkerInterface)))
    (CaptureWorkerInterface.jinit_0 this)
    this))

(defun CaptureWorkerInterface.jinit_0 (this)
  this)
(JR.inheritStatics "CaptureWorkerInterface" "RunnableInterface")
(JR.inheritStatics "CaptureWorkerInterface" "BasicEventHandlerInterface")


(JR.classPackage "CaptureWorkerInterface" "org.allbinary.input.media.image.capture")

