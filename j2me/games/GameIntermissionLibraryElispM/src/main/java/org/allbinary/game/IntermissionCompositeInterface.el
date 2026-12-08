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

(defclass IntermissionCompositeInterface (JObject)
  ())

(defun IntermissionCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'IntermissionCompositeInterface)))
    (IntermissionCompositeInterface.jinit_0 this)
    this))

(defun IntermissionCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getStartIntermissionInterface_0) (cl-defgeneric jm_getStartIntermissionInterface_0 (this)))
(cl-defmethod jm_getStartIntermissionInterface_0 ((this IntermissionCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStartIntermissionInterface")))

    
(unless (fboundp 'jm_getEndLevelIntermissionInterface_0) (cl-defgeneric jm_getEndLevelIntermissionInterface_0 (this)))
(cl-defmethod jm_getEndLevelIntermissionInterface_0 ((this IntermissionCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getEndLevelIntermissionInterface")))


(JR.classPackage "IntermissionCompositeInterface" "org.allbinary.game")

