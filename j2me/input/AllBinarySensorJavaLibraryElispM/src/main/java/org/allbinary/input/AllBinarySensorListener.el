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
;;;; package org.allbinary.input

(defclass AllBinarySensorListener (JObject)
  ())

(defun AllBinarySensorListener.jnew_0 ()
  (let ((this (make-instance 'AllBinarySensorListener)))
    (AllBinarySensorListener.jinit_0 this)
    this))

(defun AllBinarySensorListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onSensorChange_0) (cl-defgeneric jm_onSensorChange_0 (this)))
(cl-defmethod jm_onSensorChange_0 ((this AllBinarySensorListener))
  (JR.throw (JR.newException "AbstractMethodError" "onSensorChange")))


(JR.classPackage "AllBinarySensorListener" "org.allbinary.input")

