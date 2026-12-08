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

(defclass IntermissionInterface (JObject)
  ())

(defun IntermissionInterface.jnew_0 ()
  (let ((this (make-instance 'IntermissionInterface)))
    (IntermissionInterface.jinit_0 this)
    this))

(defun IntermissionInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getTimeDelayHelper_0) (cl-defgeneric jm_getTimeDelayHelper_0 (this)))
(cl-defmethod jm_getTimeDelayHelper_0 ((this IntermissionInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTimeDelayHelper")))

    
(unless (fboundp 'jm_isEnabled_0) (cl-defgeneric jm_isEnabled_0 (this)))
(cl-defmethod jm_isEnabled_0 ((this IntermissionInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isEnabled")))

    
(unless (fboundp 'jm_setEnabled_1) (cl-defgeneric jm_setEnabled_1 (this p1)))
(cl-defmethod jm_setEnabled_1 ((this IntermissionInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setEnabled")))

    
(unless (fboundp 'jm_setListener_1) (cl-defgeneric jm_setListener_1 (this p1)))
(cl-defmethod jm_setListener_1 ((this IntermissionInterface) l_enableListener)
  (JR.throw (JR.newException "AbstractMethodError" "setListener")))


(JR.classPackage "IntermissionInterface" "org.allbinary.game")

