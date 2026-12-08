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
;;;; package org.allbinary.game.health

(defclass HealthListenerInterface (JObject)
  ())

(defun HealthListenerInterface.jnew_0 ()
  (let ((this (make-instance 'HealthListenerInterface)))
    (HealthListenerInterface.jinit_0 this)
    this))

(defun HealthListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onHealthChange_0) (cl-defgeneric jm_onHealthChange_0 (this)))
(cl-defmethod jm_onHealthChange_0 ((this HealthListenerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "onHealthChange")))


(JR.classPackage "HealthListenerInterface" "org.allbinary.game.health")

