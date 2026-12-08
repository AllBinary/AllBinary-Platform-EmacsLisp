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
;;;; package org.allbinary.bounds.event

(defclass BoundsChangeEvent (AllBinaryEventObject)
  ())

    
(defun BoundsChangeEvent.jnew_1 (l_rectangle)
  (let ((this (make-instance 'BoundsChangeEvent)))
    (BoundsChangeEvent.jinit_1 this l_rectangle)
    this))

(defun BoundsChangeEvent.jinit_1 (this l_rectangle)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_rectangle) nil)))
  this)

    
(unless (fboundp 'jm_getRectangle_0) (cl-defgeneric jm_getRectangle_0 (this)))
(cl-defmethod jm_getRectangle_0 ((this BoundsChangeEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSource_0 this)))))
(JR.inheritStatics "BoundsChangeEvent" "AllBinaryEventObject")


(JR.classPackage "BoundsChangeEvent" "org.allbinary.bounds.event")

