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

(defclass MeteredGameObjectInterface (JObject)
  ())

(defun MeteredGameObjectInterface.jnew_0 ()
  (let ((this (make-instance 'MeteredGameObjectInterface)))
    (MeteredGameObjectInterface.jinit_0 this)
    this))

(defun MeteredGameObjectInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getRatios_0) (cl-defgeneric jm_getRatios_0 (this)))
(cl-defmethod jm_getRatios_0 ((this MeteredGameObjectInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getRatios")))

    
(unless (fboundp 'jm_isGood_0) (cl-defgeneric jm_isGood_0 (this)))
(cl-defmethod jm_isGood_0 ((this MeteredGameObjectInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isGood")))

    
(unless (fboundp 'jm_isDropping_0) (cl-defgeneric jm_isDropping_0 (this)))
(cl-defmethod jm_isDropping_0 ((this MeteredGameObjectInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isDropping")))


(JR.classPackage "MeteredGameObjectInterface" "org.allbinary.input.automation.module.game")

