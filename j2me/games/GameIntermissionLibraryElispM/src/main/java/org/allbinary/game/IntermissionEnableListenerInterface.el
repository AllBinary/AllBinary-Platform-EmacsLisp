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
;;;; package org.allbinary.game

(defclass IntermissionEnableListenerInterface (JObject)
  ())

(defun IntermissionEnableListenerInterface.jnew_0 ()
  (let ((this (make-instance 'IntermissionEnableListenerInterface)))
    (IntermissionEnableListenerInterface.jinit_0 this)
    this))

(defun IntermissionEnableListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_notifyIntermission_1) (cl-defgeneric jm_notifyIntermission_1 (this p1)))
(cl-defmethod jm_notifyIntermission_1 ((this IntermissionEnableListenerInterface) l_enable)
  (JR.throw (JR.newException "AbstractMethodError" "notifyIntermission")))


(JR.classPackage "IntermissionEnableListenerInterface" "org.allbinary.game")

