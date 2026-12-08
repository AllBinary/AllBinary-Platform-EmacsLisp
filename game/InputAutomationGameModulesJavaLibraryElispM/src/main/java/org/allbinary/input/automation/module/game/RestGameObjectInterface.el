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
;;;; package org.allbinary.input.automation.module.game

(defclass RestGameObjectInterface (JObject)
  ())

(defun RestGameObjectInterface.jnew_0 ()
  (let ((this (make-instance 'RestGameObjectInterface)))
    (RestGameObjectInterface.jinit_0 this)
    this))

(defun RestGameObjectInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isRestNeeded_0) (cl-defgeneric jm_isRestNeeded_0 (this)))
(cl-defmethod jm_isRestNeeded_0 ((this RestGameObjectInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isRestNeeded")))

    
(unless (fboundp 'jm_isAGoodTimeToRest_0) (cl-defgeneric jm_isAGoodTimeToRest_0 (this)))
(cl-defmethod jm_isAGoodTimeToRest_0 ((this RestGameObjectInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isAGoodTimeToRest")))


(JR.classPackage "RestGameObjectInterface" "org.allbinary.input.automation.module.game")

